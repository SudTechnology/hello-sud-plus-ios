#import <XCTest/XCTest.h>
#import "RoomLayoutHarness.h"
#import "DTUIView+Extension.h"
#import <Masonry/Masonry.h>

@interface RoomLayoutDuoTests : XCTestCase
@property(nonatomic, strong) UIWindow *fixtureWindow;
@property(nonatomic, strong) UIWindow *previousWindow;
@end
@implementation RoomLayoutDuoTests
- (void)setUp {
    [super setUp];
    XCTAssertTrue(NSThread.isMainThread);
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (![scene isKindOfClass:UIWindowScene.class] || scene.activationState != UISceneActivationStateForegroundActive) { continue; }
        UIWindowScene *windowScene = (UIWindowScene *)scene;
        for (UIWindow *window in windowScene.windows) {
            if (window.isKeyWindow) { self.previousWindow = window; }
        }
        self.fixtureWindow = [[UIWindow alloc] initWithWindowScene:windowScene];
        self.fixtureWindow.rootViewController = [UIViewController new];
        [self.fixtureWindow makeKeyAndVisible];
        break;
    }
    XCTAssertNotNil(self.fixtureWindow);
}
- (void)tearDown {
    self.fixtureWindow.hidden = YES;
    self.fixtureWindow.rootViewController = nil;
    self.fixtureWindow = nil;
    [self.previousWindow makeKeyWindow];
    self.previousWindow = nil;
    [super tearDown];
}
- (void)setDirection:(UIUserInterfaceLayoutDirection)direction forView:(UIView *)view {
    // Model an app-wide language direction without changing the simulator locale.
    view.semanticContentAttribute = direction == UIUserInterfaceLayoutDirectionRightToLeft
        ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
    for (UIView *child in view.subviews) { [self setDirection:direction forView:child]; }
}
- (RoomLayoutHarness *)roomAtSize:(CGSize)size {
    RoomLayoutHarness *room = [RoomLayoutHarness new];
    self.fixtureWindow.rootViewController = room;
    self.fixtureWindow.frame = (CGRect){CGPointMake(7, 11), size};
    room.view.frame = self.fixtureWindow.bounds;
    room.view.semanticContentAttribute = UISemanticContentAttributeForceLeftToRight;
    // Physical hardware safe-area edges stay asymmetric when the language changes.
    room.additionalSafeAreaInsets = UIEdgeInsetsMake(44, 26, 34, 18);
    [room installRoomViews];
    return room;
}
- (NSArray<NSValue *> *)roomSizes {
    return @[[NSValue valueWithCGSize:CGSizeMake(402, 874)],
             [NSValue valueWithCGSize:CGSizeMake(466, 678)],
             [NSValue valueWithCGSize:CGSizeMake(951, 669)],
             [NSValue valueWithCGSize:CGSizeMake(829, 568)]];
}
- (void)layoutRoom:(RoomLayoutHarness *)room size:(CGSize)size direction:(UIUserInterfaceLayoutDirection)direction {
    [self setDirection:direction forView:room.view];
    // A non-screen origin avoids UIKit implicitly resizing this explicit test window to its scene.
    self.fixtureWindow.frame = (CGRect){CGPointMake(7, 11), size};
    XCTAssertEqualWithAccuracy(self.fixtureWindow.bounds.size.width, size.width, 0.5);
    XCTAssertEqualWithAccuracy(self.fixtureWindow.bounds.size.height, size.height, 0.5);
    room.view.frame = self.fixtureWindow.bounds;
    [self.fixtureWindow setNeedsLayout];
    [self.fixtureWindow layoutIfNeeded];
    [room.view setNeedsUpdateConstraints];
    [room.view setNeedsLayout];
    [room.view layoutIfNeeded];
    XCTAssertEqual(room.naviView.effectiveUserInterfaceLayoutDirection, direction);
    XCTAssertEqual(room.gameMicContentView.effectiveUserInterfaceLayoutDirection, direction);
}
- (void)assertNavigation:(RoomLayoutHarness *)room direction:(UIUserInterfaceLayoutDirection)direction {
    CGRect safe = room.contentView.safeAreaLayoutGuide.layoutFrame;
    BOOL rtl = direction == UIUserInterfaceLayoutDirectionRightToLeft;
    XCTAssertGreaterThanOrEqual(CGRectGetMinX(safe), 25.5);
    XCTAssertGreaterThanOrEqual(CGRectGetWidth(room.contentView.bounds) - CGRectGetMaxX(safe), 17.5);
    XCTAssertEqualWithAccuracy(CGRectGetMinX(room.naviView.frame), CGRectGetMinX(safe) + (rtl ? 16 : 8), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMaxX(room.naviView.frame), CGRectGetMaxX(safe) - (rtl ? 8 : 16), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMinY(room.naviView.frame), CGRectGetMinY(safe) + 16, 0.5);
    XCTAssertGreaterThan(CGRectGetWidth(room.naviView.frame), 0);
    XCTAssertTrue(CGRectContainsRect(safe, room.naviView.frame));
}
- (void)testProductionRoomConstraintsInstallWithoutException {
    RoomLayoutHarness *room = [self roomAtSize:CGSizeMake(402, 874)];
    XCTAssertNoThrow([room dtLayoutViews]);
    XCTAssertNoThrow([room.view layoutIfNeeded]);
}
- (void)testProductionMicrophoneConstraintsSwitchBothStates {
    RoomLayoutHarness *room = [self roomAtSize:CGSizeMake(568, 829)];
    [room dtLayoutViews];
    [UIView performWithoutAnimation:^{
        XCTAssertNoThrow([room changeScaleSmallMic:YES]);
        XCTAssertNoThrow([room changeScaleSmallMic:NO]);
    }];
}
- (void)testProductionNavigationRespectsSafeAreaAfterResize {
    RoomLayoutHarness *room = [self roomAtSize:CGSizeMake(402, 874)];
    [room dtLayoutViews];
    for (NSValue *value in self.roomSizes) {
        [self layoutRoom:room size:value.CGSizeValue direction:UIUserInterfaceLayoutDirectionLeftToRight];
        [self assertNavigation:room direction:UIUserInterfaceLayoutDirectionLeftToRight];
    }
}
- (void)testRealDirectionalSafeAreaGettersReferenceTheGuideAndDirectionalAttributes {
    UIView *view = [UIView new];
    MASViewAttribute *leading = view.dt_safeAreaLayoutGuideLeading;
    MASViewAttribute *trailing = view.dt_safeAreaLayoutGuideTrailing;
    XCTAssertEqual(leading.item, view.safeAreaLayoutGuide);
    XCTAssertEqual(trailing.item, view.safeAreaLayoutGuide);
    XCTAssertEqual(leading.layoutAttribute, NSLayoutAttributeLeading);
    XCTAssertEqual(trailing.layoutAttribute, NSLayoutAttributeTrailing);
}
- (void)testProductionNavigationMirrorsAsymmetricInsetsInRTLAfterResize {
    RoomLayoutHarness *room = [self roomAtSize:CGSizeMake(466, 678)];
    [room dtLayoutViews];
    for (NSValue *value in self.roomSizes) {
        [self layoutRoom:room size:value.CGSizeValue direction:UIUserInterfaceLayoutDirectionLeftToRight];
        [self assertNavigation:room direction:UIUserInterfaceLayoutDirectionLeftToRight];
        CGFloat ltrWidth = CGRectGetWidth(room.naviView.frame);
        CGFloat ltrX = CGRectGetMinX(room.naviView.frame);
        CGRect physicalSafeFrame = room.contentView.safeAreaLayoutGuide.layoutFrame;
        [self layoutRoom:room size:value.CGSizeValue direction:UIUserInterfaceLayoutDirectionRightToLeft];
        XCTAssertTrue(CGRectEqualToRect(room.contentView.safeAreaLayoutGuide.layoutFrame, physicalSafeFrame));
        [self assertNavigation:room direction:UIUserInterfaceLayoutDirectionRightToLeft];
        XCTAssertEqualWithAccuracy(CGRectGetWidth(room.naviView.frame), ltrWidth, 0.5);
        XCTAssertEqualWithAccuracy(CGRectGetMinX(room.naviView.frame), ltrX + 8, 0.5);
    }
}
- (void)testProductionMicrophoneCompactStateMirrorsAndFullStatePreservesSafeArea {
    RoomLayoutHarness *room = [self roomAtSize:CGSizeMake(466, 678)];
    [room dtLayoutViews];
    for (NSValue *value in self.roomSizes) {
        for (NSNumber *rtl in @[@NO, @YES]) {
            UIUserInterfaceLayoutDirection direction = rtl.boolValue
                ? UIUserInterfaceLayoutDirectionRightToLeft : UIUserInterfaceLayoutDirectionLeftToRight;
            [self layoutRoom:room size:value.CGSizeValue direction:direction];
            [UIView performWithoutAnimation:^{ [room changeScaleSmallMic:YES]; }];
            CGRect safe = room.contentView.safeAreaLayoutGuide.layoutFrame;
            CGRect compact = room.gameMicContentView.frame;
            XCTAssertEqualWithAccuracy(compact.size.width, 115, 0.5);
            XCTAssertEqualWithAccuracy(compact.size.height, 24, 0.5);
            XCTAssertEqualWithAccuracy(CGRectGetMinY(compact), CGRectGetMaxY(room.naviView.frame) + 31, 0.5);
            if (rtl.boolValue) {
                XCTAssertEqualWithAccuracy(CGRectGetMinX(compact), CGRectGetMinX(safe), 0.5);
            } else {
                XCTAssertEqualWithAccuracy(CGRectGetMaxX(compact), CGRectGetMaxX(safe), 0.5);
            }
            XCTAssertTrue(CGRectContainsRect(safe, compact));
            [UIView performWithoutAnimation:^{ [room changeScaleSmallMic:NO]; }];
            CGRect full = room.gameMicContentView.frame;
            XCTAssertEqualWithAccuracy(CGRectGetMinX(full), CGRectGetMinX(safe), 0.5);
            XCTAssertEqualWithAccuracy(CGRectGetMaxX(full), CGRectGetMaxX(safe), 0.5);
            XCTAssertEqualWithAccuracy(CGRectGetMinY(full), CGRectGetMaxY(room.naviView.frame), 0.5);
            XCTAssertEqualWithAccuracy(full.size.height, 55, 0.5);
        }
    }
}
@end
