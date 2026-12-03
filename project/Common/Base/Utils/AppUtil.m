//
//  AppUtil.m
//  HelloSud-iOS
//
//  Created by Mary on 2022/1/18.
//

#import "AppUtil.h"

@implementation AppUtil

#pragma mark - 字典 json字符串互转
+ (NSString*)dictionaryToJson: (NSDictionary *)dic {
    NSError *parseError = nil;
    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:dic options:NSJSONWritingPrettyPrinted error:&parseError];
    return [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];
}

+ (NSDictionary *)turnStringToDictionary: (NSString *)turnString {
    NSData *turnData = [turnString dataUsingEncoding:NSUTF8StringEncoding];
    NSError *parseError = nil;
    NSDictionary *turnDic = [NSJSONSerialization JSONObjectWithData:turnData options:0 error:&parseError];
    return turnDic;
}

+ (NSMutableAttributedString *)getAttributedStringWithString:(NSString *)string color:(NSString*)color {
    NSMutableAttributedString * attributedString = [[NSMutableAttributedString alloc]initWithString:string];
    [attributedString addAttribute:NSForegroundColorAttributeName value:[UIColor dt_colorWithHexString:color alpha:1] range:NSMakeRange(0, attributedString.length)];
    return attributedString;
}

/// 当前APP window视图
+ (UIWindow *)currentWindow {
    UIWindow *candidate = nil;
    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
            if (![scene isKindOfClass:UIWindowScene.class] ||
                (scene.activationState != UISceneActivationStateForegroundActive &&
                 scene.activationState != UISceneActivationStateForegroundInactive)) { continue; }
            for (UIWindow *window in ((UIWindowScene *)scene).windows) {
                if (window.windowLevel != UIWindowLevelNormal || window.isHidden) { continue; }
                if (window.isKeyWindow) { return window; }
                candidate = window;
            }
        }
    }
    if (candidate) { return candidate; }
    id<UIApplicationDelegate> delegate = UIApplication.sharedApplication.delegate;
    if ([delegate respondsToSelector:@selector(window)] && delegate.window) { return delegate.window; }
    for (UIWindow *window in UIApplication.sharedApplication.windows) {
        if (window.windowLevel == UIWindowLevelNormal && !window.isHidden) { return window; }
    }
    return nil;
}

//获取当前最上层的控制器
+ (UIViewController *)currentViewController {
    UIViewController *controller = self.currentWindow.rootViewController;
    while (controller) {
        UIViewController *next = nil;
        if (controller.presentedViewController && !controller.presentedViewController.isBeingDismissed) {
            next = controller.presentedViewController;
        } else if ([controller isKindOfClass:UITabBarController.class]) {
            next = ((UITabBarController *)controller).selectedViewController;
        } else if ([controller isKindOfClass:UINavigationController.class]) {
            next = ((UINavigationController *)controller).visibleViewController;
        }
        if (!next || next == controller) { break; }
        controller = next;
    }
    return controller;
}

/// 复制内容到剪切板
/// @param content content
/// @param msg content
+ (void)copyToPasteProcess:(NSString *)content toast:(NSString *)msg {
    [UIPasteboard generalPasteboard].string = content;
    if (msg) {
        [ToastUtil show:msg];
    }
}

@end
