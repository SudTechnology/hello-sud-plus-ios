#import <XCTest/XCTest.h>
#import <UIKit/UIKit.h>
#import "SudGameBaseEventHandler.h"

@interface CoreStateHandle : NSObject <ISUDFSMStateHandle>
@property(nonatomic, assign) NSUInteger successes;
@property(nonatomic, assign) NSUInteger failures;
@property(nonatomic, copy) NSString *lastSuccess;
@property(nonatomic, copy) NSString *lastFailure;
@end
@implementation CoreStateHandle
- (void)success:(NSString *)json { self.successes++; self.lastSuccess = json; }
- (void)failure:(NSString *)json { self.failures++; self.lastFailure = json; }
@end

@interface CoreConfigListener : NSObject <SudFSMMGListener>
@property(nonatomic, assign) NSUInteger calls;
@property(nonatomic, assign) BOOL fail;
@end
@implementation CoreConfigListener
- (void)onGetGameCfg:(id<ISUDFSMStateHandle>)handle dataJson:(NSString *)json {
    self.calls++;
    if (self.fail) { [handle failure:@"{\"ret_code\":-1}"]; }
    else { [handle success:@"{\"ret_code\":0,\"autoScale\":0}"]; }
}
- (void)onGetGameViewInfo:(id<ISUDFSMStateHandle>)handle dataJson:(NSString *)json { [handle success:@"{}"]; }
- (void)onExpireCode:(id<ISUDFSMStateHandle>)handle dataJson:(NSString *)json { [handle success:@"{}"]; }
@end

// Real UIView bounds, controlled safe-area getter and screen metrics; no global swizzling.
@interface CoreScreenFixture : NSObject
@property(nonatomic, assign) CGFloat scale;
@property(nonatomic, assign) CGFloat nativeScale;
@end
@implementation CoreScreenFixture
@end
@interface CoreWindowFixture : NSObject
@property(nonatomic, strong) CoreScreenFixture *screen;
@end
@implementation CoreWindowFixture
@end
@interface CoreGameView : UIView
@property(nonatomic, strong) CoreWindowFixture *fixtureWindow;
@property(nonatomic, assign) UIEdgeInsets fixtureInsets;
@property(nonatomic, assign) NSUInteger forcedLayouts;
@end
@implementation CoreGameView
- (UIWindow *)window { return (UIWindow *)self.fixtureWindow; }
- (UIEdgeInsets)safeAreaInsets { return self.fixtureInsets; }
- (void)layoutIfNeeded { self.forcedLayouts++; [super layoutIfNeeded]; }
@end

@interface CoreCachedViewInfoHandler : SudGameBaseEventHandler
@property(nonatomic, strong) GameViewInfoModel *cachedViewInfo;
@end
@implementation CoreCachedViewInfoHandler
- (GameViewInfoModel *)onGetGameViewInfo { return self.cachedViewInfo; }
@end

@interface SUDPlusCoreDuoTests : XCTestCase
@end
@implementation SUDPlusCoreDuoTests
- (void)setUp {
    [super setUp];
    XCTAssertTrue(NSThread.isMainThread);
    // SDK declarations are imported from the real XCFramework; its runtime is not linked.
    XCTAssertNil(NSClassFromString(@"SUDGI"));
}
- (NSDictionary *)decode:(NSString *)json {
    XCTAssertNotNil(json);
    NSError *error = nil;
    id result = [NSJSONSerialization JSONObjectWithData:[json dataUsingEncoding:NSUTF8StringEncoding] options:0 error:&error];
    XCTAssertNil(error);
    XCTAssertTrue([result isKindOfClass:NSDictionary.class]);
    return result;
}
- (CoreGameView *)gameView {
    CoreScreenFixture *screen = [CoreScreenFixture new];
    screen.scale = 3;
    screen.nativeScale = 2.807174887892377;
    CoreWindowFixture *window = [CoreWindowFixture new];
    window.screen = screen;
    CoreGameView *view = [[CoreGameView alloc] initWithFrame:CGRectMake(0, 0, 951, 669)];
    view.fixtureWindow = window;
    view.fixtureInsets = UIEdgeInsetsMake(20, 44, 34, 84);
    return view;
}
- (void)configure:(SudGameBaseEventHandler *)handler view:(UIView *)view {
    SudGameLoadConfigModel *config = [SudGameLoadConfigModel new];
    config.gameView = view;
    [handler setupLoadConfigModel:config];
}
- (NSDictionary *)queryViewInfo:(SudGameBaseEventHandler *)handler {
    CoreStateHandle *handle = [CoreStateHandle new];
    [handler.sudFSMMGDecorator onGetGameViewInfo:handle dataJson:@"{}"];
    XCTAssertEqual(handle.successes, 1u);
    XCTAssertEqual(handle.failures, 0u);
    return [self decode:handle.lastSuccess];
}
- (void)testAutoScaleDefaultsToOneAndExplicitZeroSurvivesSerialization {
    XCTAssertEqual([GameCfgModel new].autoScale, 1);
    GameCfgModel *config = [GameCfgModel defaultCfgModel];
    XCTAssertEqualObjects([self decode:config.toJSON][@"autoScale"], @1);
    config.autoScale = 0;
    XCTAssertEqualObjects([self decode:config.toJSON][@"autoScale"], @0);
}
- (void)testDecoratorWithoutListenerCompletesConfigOnceWithAutoScale {
    SudFSMMGDecorator *decorator = [SudFSMMGDecorator new];
    CoreStateHandle *handle = [CoreStateHandle new];
    [decorator onGetGameCfg:handle dataJson:@"{}"];
    XCTAssertEqual(handle.successes, 1u);
    XCTAssertEqual(handle.failures, 0u);
    XCTAssertEqualObjects([self decode:handle.lastSuccess][@"ret_code"], @0);
    XCTAssertEqualObjects([self decode:handle.lastSuccess][@"autoScale"], @1);
}
- (void)testDecoratorListenerSuccessIsNotFollowedByFallbackSuccess {
    SudFSMMGDecorator *decorator = [SudFSMMGDecorator new];
    CoreConfigListener *listener = [CoreConfigListener new];
    [decorator setEventListener:listener];
    CoreStateHandle *handle = [CoreStateHandle new];
    [decorator onGetGameCfg:handle dataJson:@"{}"];
    XCTAssertEqual(listener.calls, 1u);
    XCTAssertEqual(handle.successes, 1u);
    XCTAssertEqual(handle.failures, 0u);
    XCTAssertEqualObjects([self decode:handle.lastSuccess][@"autoScale"], @0);
}
- (void)testDecoratorListenerFailureIsNotFollowedByFallbackSuccess {
    SudFSMMGDecorator *decorator = [SudFSMMGDecorator new];
    CoreConfigListener *listener = [CoreConfigListener new];
    listener.fail = YES;
    [decorator setEventListener:listener];
    CoreStateHandle *handle = [CoreStateHandle new];
    [decorator onGetGameCfg:handle dataJson:@"{}"];
    XCTAssertEqual(listener.calls, 1u);
    XCTAssertEqual(handle.failures, 1u);
    XCTAssertEqual(handle.successes, 0u);
}
- (void)testBaseHandlerConfigThroughDecoratorCompletesOnlyOnce {
    SudGameBaseEventHandler *handler = [SudGameBaseEventHandler new];
    CoreStateHandle *handle = [CoreStateHandle new];
    [handler.sudFSMMGDecorator onGetGameCfg:handle dataJson:@"{}"];
    XCTAssertEqual(handle.successes, 1u);
    XCTAssertEqual(handle.failures, 0u);
    XCTAssertEqualObjects([self decode:handle.lastSuccess][@"autoScale"], @1);
}
- (void)testFoldedAndUnfoldedBoundsUseRenderScaleAndAllSafeAreaEdges {
    SudGameBaseEventHandler *handler = [SudGameBaseEventHandler new];
    CoreGameView *view = [self gameView];
    [self configure:handler view:view];
    NSUInteger layoutsBefore = view.forcedLayouts;
    for (NSValue *value in @[[NSValue valueWithCGSize:CGSizeMake(466, 678)],
                             [NSValue valueWithCGSize:CGSizeMake(951, 669)],
                             [NSValue valueWithCGSize:CGSizeMake(678, 466)],
                             [NSValue valueWithCGSize:CGSizeMake(466, 678)]]) {
        CGSize size = value.CGSizeValue;
        view.bounds = (CGRect){CGPointZero, size};
        view.fixtureWindow.screen.nativeScale = size.width > size.height ? 2.807174887892377 : 3;
        view.fixtureInsets = UIEdgeInsetsMake(20, 44, 34, size.width > size.height ? 84 : 0);
        NSDictionary *result = [self queryViewInfo:handler];
        XCTAssertEqualObjects(result[@"view_size"][@"width"], @((NSInteger)(size.width * 3)));
        XCTAssertEqualObjects(result[@"view_size"][@"height"], @((NSInteger)(size.height * 3)));
        XCTAssertEqualObjects(result[@"view_game_rect"][@"top"], @60);
        XCTAssertEqualObjects(result[@"view_game_rect"][@"left"], @132);
        XCTAssertEqualObjects(result[@"view_game_rect"][@"bottom"], @102);
        XCTAssertEqualObjects(result[@"view_game_rect"][@"right"], size.width > size.height ? @252 : @0);
    }
    XCTAssertEqual(view.forcedLayouts, layoutsBefore);
}
- (void)testGameWindowScaleOverridesMainScreenAndNativeScale {
    SudGameBaseEventHandler *handler = [SudGameBaseEventHandler new];
    CoreGameView *view = [self gameView];
    view.fixtureWindow.screen.scale = 2;
    view.fixtureWindow.screen.nativeScale = 2.807174887892377;
    [self configure:handler view:view];
    NSDictionary *result = [self queryViewInfo:handler];
    XCTAssertEqualObjects(result[@"view_size"][@"width"], @1902);
    XCTAssertEqualObjects(result[@"view_size"][@"height"], @1338);
    XCTAssertEqualObjects(result[@"view_game_rect"][@"left"], @88);
    XCTAssertEqualObjects(result[@"view_game_rect"][@"right"], @168);
}
- (void)testReusedHostPointModelIsNotMultipliedOnRepeatedQueries {
    CoreCachedViewInfoHandler *handler = [CoreCachedViewInfoHandler new];
    CoreGameView *view = [self gameView];
    [self configure:handler view:view];
    handler.cachedViewInfo = [GameViewInfoModel new];
    handler.cachedViewInfo.view_size.width = 951;
    handler.cachedViewInfo.view_size.height = 669;
    handler.cachedViewInfo.view_game_rect.top = 20;
    handler.cachedViewInfo.view_game_rect.left = 44;
    handler.cachedViewInfo.view_game_rect.right = 84;
    handler.cachedViewInfo.view_game_rect.bottom = 34;
    for (NSUInteger i = 0; i < 3; i++) {
        NSDictionary *result = [self queryViewInfo:handler];
        XCTAssertEqualObjects(result[@"view_size"][@"width"], @2853);
        XCTAssertEqualObjects(result[@"view_size"][@"height"], @2007);
        XCTAssertEqualObjects(result[@"view_game_rect"][@"right"], @252);
        XCTAssertEqual(handler.cachedViewInfo.view_size.width, 951);
        XCTAssertEqual(handler.cachedViewInfo.view_size.height, 669);
        XCTAssertEqual(handler.cachedViewInfo.view_game_rect.right, 84);
        XCTAssertEqual(handler.cachedViewInfo.view_game_rect.bottom, 34);
    }
}
@end
