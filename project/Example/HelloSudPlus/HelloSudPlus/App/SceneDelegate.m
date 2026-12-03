#import "SceneDelegate.h"
#import "AppDelegate.h"

@implementation SceneDelegate

- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    if (![scene isKindOfClass:UIWindowScene.class]) { return; }
    self.window = [[UIWindow alloc] initWithWindowScene:(UIWindowScene *)scene];
    AppDelegate *delegate = (AppDelegate *)UIApplication.sharedApplication.delegate;
    // 兼容现有登录切根、弹窗及 SDK 通过 AppDelegate.window 访问主窗口的方式。
    delegate.window = self.window;
    self.window.backgroundColor = UIColor.whiteColor;
    self.window.rootViewController = [delegate initialRootViewController];
    [self.window makeKeyAndVisible];
    for (NSUserActivity *activity in connectionOptions.userActivities) {
        [self scene:scene continueUserActivity:activity];
    }
}

- (void)sceneDidBecomeActive:(UIScene *)scene {
    DDLogDebug(@"sceneDidBecomeActive");
}

- (void)sceneWillResignActive:(UIScene *)scene {
    DDLogDebug(@"sceneWillResignActive");
}

- (void)sceneWillEnterForeground:(UIScene *)scene {
    DDLogDebug(@"sceneWillEnterForeground");
    AppDelegate *delegate = (AppDelegate *)UIApplication.sharedApplication.delegate;
    [delegate applicationWillEnterForeground:UIApplication.sharedApplication];
}

- (void)sceneDidEnterBackground:(UIScene *)scene {
    DDLogDebug(@"sceneDidEnterBackground");
    AppDelegate *delegate = (AppDelegate *)UIApplication.sharedApplication.delegate;
    [delegate applicationDidEnterBackground:UIApplication.sharedApplication];
}

- (void)scene:(UIScene *)scene continueUserActivity:(NSUserActivity *)userActivity {
    AppDelegate *delegate = (AppDelegate *)UIApplication.sharedApplication.delegate;
    [delegate application:UIApplication.sharedApplication continueUserActivity:userActivity restorationHandler:^(NSArray<id<UIUserActivityRestoring>> *objects) {}];
}

- (void)sceneDidDisconnect:(UIScene *)scene {
    AppDelegate *delegate = (AppDelegate *)UIApplication.sharedApplication.delegate;
    if (delegate.window == self.window) { delegate.window = nil; }
    self.window = nil;
}

@end
