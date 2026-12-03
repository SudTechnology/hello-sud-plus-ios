//
//  MainTabBarController.m
//  HelloSud-iOS
//
//  Created by kaniel on 2022/1/20.
//

#import "MainTabBarController.h"
#import "GameListViewController.h"
#import "HSSettingViewController.h"
#import "HomeViewController.h"
#import "MyViewController.h"
#import "GameTabViewController.h"
#import "LLMBotViewController.h"

@interface MainTabBarController ()

@end

@implementation MainTabBarController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.whiteColor;
    
    // 白底由系统外观绘制，TabBar 本体保持透明，避免覆盖独立渲染的侧栏按钮。
    self.tabBar.backgroundColor = UIColor.clearColor;
    UITabBarAppearance *appearance = [self.tabBar.standardAppearance copy];
    [appearance configureWithOpaqueBackground];
    appearance.backgroundColor = UIColor.whiteColor;
    self.tabBar.standardAppearance = appearance;
    self.tabBar.scrollEdgeAppearance = appearance;
    [[UITabBarItem appearance] setTitleTextAttributes:@{NSForegroundColorAttributeName:HEX_COLOR(@"#8C8C8C")} forState: UIControlStateNormal];
    [[UITabBarItem appearance] setTitleTextAttributes:@{NSForegroundColorAttributeName:HEX_COLOR(@"#000000")} forState: UIControlStateSelected];
    self.tabBar.tintColor = HEX_COLOR(@"#000000");
    [self configMainPage];
}

- (void)configMainPage {
    // Do any additional setup after loading the view.
    
    HomeViewController *home = [[HomeViewController alloc]init];
    BaseNavigationViewController * navHome = [[BaseNavigationViewController alloc]initWithRootViewController:home];
    home.tabBarItem.title = NSString.dt_tab_home;
    home.tabBarItem.selectedImage = [[UIImage imageNamed:@"tabbar_icon_game_list"]imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    home.tabBarItem.image = [UIImage imageNamed:@"tabbar_icon_game_list"];
    
    GameTabViewController *game = [[GameTabViewController alloc]init];
    BaseNavigationViewController * navGame = [[BaseNavigationViewController alloc]initWithRootViewController:game];
    game.tabBarItem.title = @"dt_tab_game".dt_lan;
    game.tabBarItem.selectedImage = [[UIImage imageNamed:@"tabbar_icon_game"]imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    game.tabBarItem.image = [UIImage imageNamed:@"tabbar_icon_game"];
    
    LLMBotViewController *llmBot = [[LLMBotViewController alloc]init];
    BaseNavigationViewController * navLlmBot = [[BaseNavigationViewController alloc]initWithRootViewController:llmBot];
    llmBot.tabBarItem.title = @"dt_tab_llm".dt_lan;
    llmBot.tabBarItem.selectedImage = [[UIImage imageNamed:@"tabbar_icon_bot_selected"]imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    llmBot.tabBarItem.image = [[UIImage imageNamed:@"tabbar_icon_bot_unselected"]imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
//    llmBot.tabBarItem.image = [UIImage imageNamed:@"tabbar_icon_bot_unselected"];
    
    GameListViewController *gameList = [[GameListViewController alloc]init];
    BaseNavigationViewController * navGameList = [[BaseNavigationViewController alloc]initWithRootViewController:gameList];
    gameList.tabBarItem.title = NSString.dt_tab_room;
    gameList.tabBarItem.selectedImage = [[UIImage imageNamed:@"tabbar_icon_room"]imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
    gameList.tabBarItem.image = [UIImage imageNamed:@"tabbar_icon_room"];

    MyViewController *setting = [[MyViewController alloc]init];
    BaseNavigationViewController * navSetting = [[BaseNavigationViewController alloc]initWithRootViewController:setting];
    setting.tabBarItem.title = NSString.dt_tab_my;
    setting.tabBarItem.image = [UIImage imageNamed:@"tabbar_icon_my"];
    setting.tabBarItem.selectedImage = [[UIImage imageNamed:@"tabbar_icon_my"] imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];

    [self addChildViewController:navGame];
    [self addChildViewController:navHome];
    [self addChildViewController:navLlmBot];
    [self addChildViewController:navGameList];
    [self addChildViewController:navSetting];
    
}


- (UIInterfaceOrientationMask)supportedInterfaceOrientations {
    UIViewController *visibleViewController = self.presentedViewController;
    if (!visibleViewController || visibleViewController.isBeingDismissed || [visibleViewController isKindOfClass:UIAlertController.class]) {
        visibleViewController = self.selectedViewController;
    }
    if ([visibleViewController isKindOfClass:NSClassFromString(@"AVFullScreenViewController")]) {
        return visibleViewController.supportedInterfaceOrientations;
    }

    return [visibleViewController supportedInterfaceOrientations];
}
@end
