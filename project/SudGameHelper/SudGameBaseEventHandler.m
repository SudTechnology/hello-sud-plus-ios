//
//  SudGameBaseEventHandler.m
//  QuickStart
//
//  Created by kaniel on 2024/1/16.
//  Copyright © 2024 Sud.Tech (https://sud.tech). All rights reserved.
//

#import "SudGameBaseEventHandler.h"

@implementation SudGameLoadConfigModel
@end

@interface SudGameBaseEventHandler()
@property (nonatomic, strong) SudFSMMGDecorator *sudFSMMGDecorator;
@property (nonatomic, strong) SudFSTAPPDecorator *sudFSTAPPDecorator;
@property(nonatomic, strong)SudGameLoadConfigModel *loadConfigModel;

@end

@implementation SudGameBaseEventHandler

- (void)dealloc {
    NSLog(@"SudGameBaseEventHandler dealloc");
}

- (instancetype)init {
    if (self = [super init]) {
        [self createSudMGPWrapper];
    }
    return self;
}


- (void)createSudMGPWrapper {
    self.sudFSTAPPDecorator = [[SudFSTAPPDecorator alloc] init];
    self.sudFSMMGDecorator = [[SudFSMMGDecorator alloc] init];
    [self.sudFSMMGDecorator setEventListener:self];
}


- (void)setupLoadConfigModel:(SudGameLoadConfigModel *)loadConfigModel {
    self.loadConfigModel = loadConfigModel;
}

- (void)onGetCode:(nonnull NSString *)userId success:(nonnull SudGmSuccessStringBlock)success fail:(nonnull SudGmFailedBlock)fail {
    NSAssert(NO, @"Please implement the onGetCode callback of SudGameBaseEventHandler.");
    if (fail) {
        fail(-1, @"Please implement the onGetCode callback of SudGameBaseEventHandler.");
    }
}

- (nonnull GameCfgModel *)onGetGameCfg {
    return [GameCfgModel defaultCfgModel];
}

- (nonnull GameViewInfoModel *)onGetGameViewInfo {
    GameViewInfoModel *m = [[GameViewInfoModel alloc] init];
    UIView *gameView = self.loadConfigModel.gameView;
    CGRect gameViewRect = gameView.bounds;
    UIEdgeInsets safeArea = gameView.safeAreaInsets;
    // 使用当前游戏容器的逻辑尺寸和安全区，由回调统一换算为渲染像素。
    // Use the current game container; the callback converts points to render pixels.
    m.view_size.width = gameViewRect.size.width;
    m.view_size.height = gameViewRect.size.height;
    m.view_game_rect.top = safeArea.top;
    m.view_game_rect.left = safeArea.left;
    m.view_game_rect.right = safeArea.right;
    m.view_game_rect.bottom = safeArea.bottom;
    return m;
}



#pragma mark =======SudFSMMGListener 游戏SDK回调 Game SDK callback=======

#pragma mark 启动游戏开发者针对游戏相关自定义配置 Launch game developer for game related custom configuration

- (void)onGetGameCfg:(nonnull id <ISUDFSMStateHandle>)handle dataJson:(nonnull NSString *)dataJson {

    // 默认游戏配置
    // Default game configuration
    GameCfgModel *m = [self onGetGameCfg];
    NSString *configJsonStr = m.toJSON;
    NSLog(@"onGetGameCfg:%@", configJsonStr);
    [handle success:configJsonStr];
}

- (void)onGetGameViewInfo:(nonnull id <ISUDFSMStateHandle>)handle dataJson:(nonnull NSString *)dataJson {

    UIView *gameView = self.loadConfigModel.gameView;
    NSAssert(gameView, @"Must set the gameView");
    // 与游戏渲染层使用相同倍率；Duo 展开后的 nativeScale 可能不同。
    // Match the game drawable scale, which can differ from nativeScale on Duo.
    UIScreen *screen = gameView.window.screen ?: UIScreen.mainScreen;
    CGFloat scale = screen.scale;
    GameViewInfoModel *viewInfo = [self onGetGameViewInfo];
    // 不修改宿主返回的 point 模型，避免复用模型时重复放大。
    // Keep the host's point model unchanged when it is reused for later queries.
    GameViewInfoModel *m = [[GameViewInfoModel alloc] init];
    m.view_size.width = (NSInteger)(viewInfo.view_size.width * scale);
    m.view_size.height = (NSInteger)(viewInfo.view_size.height * scale);
    m.view_game_rect.top = (NSInteger)(viewInfo.view_game_rect.top * scale);
    m.view_game_rect.left = (NSInteger)(viewInfo.view_game_rect.left * scale);
    m.view_game_rect.right = (NSInteger)(viewInfo.view_game_rect.right * scale);
    m.view_game_rect.bottom = (NSInteger)(viewInfo.view_game_rect.bottom * scale);

    m.ret_code = 0;
    m.ret_msg = @"success";
    NSString *viewInfoJsonStr = m.toJSON;
#ifdef DDLogDebug
    UIApplicationState state = UIApplication.sharedApplication.applicationState;
    NSString *appState = @"foreground-active";
    if (state == UIApplicationStateBackground) {
        appState = @"background";
    } else if (state == UIApplicationStateInactive) {
        appState = @"foreground-inactive";
    }
    DDLogDebug(@"onGetGameViewInfo: appState=%@ viewInfo=%@", appState, viewInfoJsonStr);
#endif
    [handle success:viewInfoJsonStr];
}


- (void)onExpireCode:(nonnull id<ISUDFSMStateHandle>)handle dataJson:(nonnull NSString *)dataJson {
    // 请求业务服务器刷新令牌 Code更新
    // Request the service server to refresh the token Code update
    [self onGetCode:self.loadConfigModel.userId success:^(NSString * _Nonnull code) {
        // 调用游戏接口更新令牌
        // Call game interface update token
        [self.sudFSTAPPDecorator updateCode:code];
    } fail:^(NSInteger errCode, NSString * _Nullable errMsg) {
        NSLog(@"onExpireCode error:%@(%@)", errMsg, @(errCode));
    }];

}

/// 游戏开始
- (void)onGameStarted {
    /// 此时表明游戏加载成功
    /// The game is loaded successfully
    NSLog(@"Game load finished");
}

/// 游戏销毁
/// Game destruction
- (void)onGameDestroyed {
    NSLog(@"Game destroyed");
}

@end
