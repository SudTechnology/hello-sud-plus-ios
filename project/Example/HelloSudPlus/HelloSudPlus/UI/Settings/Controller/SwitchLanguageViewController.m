//
//  SwitchLanguageViewController.m
//  HelloSud-iOS
//
//  Created by Mary on 2022/3/23.
//  Copyright © 2022 Sud.Tech (https://sud.tech). All rights reserved.
//

#import "SwitchLanguageViewController.h"
#import "MainTabBarController.h"
#import "SwitchLangTableViewCell.h"
#import "SwitchLangModel.h"
#import "SuspendRoomView.h"

@interface SwitchLanguageViewController ()<UITableViewDelegate, UITableViewDataSource>
@property(nonatomic, strong)UITableView *tableView;
@property(nonatomic, strong)UIView *contactUsView;
/// 页面数据
@property(nonatomic, strong)NSArray <SwitchLangModel *>*arrData;
@end

@implementation SwitchLanguageViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title = NSString.dt_settings_switch_language;
    [self configData];
}


/// 配置页面数据
- (void)configData {
    NSArray <SwitchLangModel *>*dataArray = [SettingsService getLanguageArr];
    
    BOOL isNotSupportLanguage = [SettingsService isNotSupportLanguage];
    if (LanguageUtil.userLanguage.length > 0) {
        NSString *str = [[NSBundle currentLanguage] languageCountryCode];
        for (NSInteger i = 0; i < dataArray.count; i++) {
            SwitchLangModel *model = dataArray[i];
            if (isNotSupportLanguage) {
                model.isSelect = i == 0;
            } else {
                model.isSelect = [model.language isEqualToString:str];
            }
        }
    }
    self.arrData = dataArray;
    [self.tableView reloadData];
}

- (void)dtAddViews {
    [super dtAddViews];
    self.view.backgroundColor = HEX_COLOR(@"#F5F6FB");
    [self.view addSubview:self.tableView];
    
}

- (void)dtLayoutViews {
    [super dtLayoutViews];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.view.mas_safeAreaLayoutGuideTop).offset(20);
        make.leading.equalTo(self.view.dt_safeAreaLayoutGuideLeading).offset(16);
        make.trailing.equalTo(self.view.dt_safeAreaLayoutGuideTrailing).offset(-16);
        make.bottom.equalTo(self.view.mas_safeAreaLayoutGuideBottom);
    }];
}

#pragma makr lazy
- (UITableView *)tableView {
    if (_tableView == nil) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        [_tableView registerClass:[SwitchLangTableViewCell class] forCellReuseIdentifier:@"SwitchLangTableViewCell"];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.backgroundColor = HEX_COLOR(@"#F5F6FB");
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        _tableView.showsHorizontalScrollIndicator = NO;
        _tableView.showsVerticalScrollIndicator = NO;
        
    }
    return _tableView;
}

- (void)changeLanguage:(NSIndexPath *)indexPath {
    SwitchLangModel *model = self.arrData[indexPath.row];
    if (model.isSelect) {
        return;
    }
    for (SwitchLangModel *model in self.arrData) {
        model.isSelect = NO;
    }
    model.isSelect = !model.isSelect;
    [self.tableView reloadData];
    
    LanguageUtil.userLanguage = model.language;
    
    [[AppService shared] setupNetWorkHeader];
    
    //创建新的UITabbarController
    MainTabBarController *tabbar = [MainTabBarController new];
    //找到对应的nav
//    tabbar.selectedIndex = 2;
//    BaseNavigationViewController *nav = tabbar.selectedViewController;
//    NSMutableArray *navVCs = nav.viewControllers.mutableCopy;
//
//    //添加指定vc到nav栈中
//    SwitchLanguageViewController *vc = [SwitchLanguageViewController new];
//    vc.hidesBottomBarWhenPushed = YES;
//    [navVCs addObject:vc];
    
    //主线程刷新UI
    dispatch_async(dispatch_get_main_queue(), ^{
        [UIApplication sharedApplication].delegate.window.rootViewController = tabbar;
//        nav.viewControllers = navVCs;
        [ToastUtil show:NSString.dt_room_switched_language];
        NSLog(@"当前语言 %@", [NSBundle currentLanguage]);
    });
}

#pragma mark UITableViewDelegate
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"SwitchLangTableViewCell" forIndexPath:indexPath];
    return cell;
}

- (void)tableView:(UITableView *)tableView willDisplayCell:(UITableViewCell *)cell forRowAtIndexPath:(NSIndexPath *)indexPath {
    SwitchLangTableViewCell *c = (SwitchLangTableViewCell *)cell;
    c.model = self.arrData[indexPath.row];
    c.isShowTopLine = indexPath.row > 0;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    WeakSelf
    [SuspendRoomView exitRoom:^{
        [self changeLanguage:indexPath];
    }];
}

//- (BOOL)tableView:(UITableView *)tableView shouldHighlightRowAtIndexPath:(NSIndexPath *)indexPath {
//    SwitchLangModel *model = self.arrData[indexPath.row];
//    return model.isMore;
//}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.arrData.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 56;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return 24;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    return 0;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    return UIView.new;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    return UIView.new;
}

@end
