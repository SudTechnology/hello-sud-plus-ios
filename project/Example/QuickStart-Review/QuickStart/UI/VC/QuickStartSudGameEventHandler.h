//
//  QuickStartSudGameEventHandler.h
//  QuickStart
//
//  Created by kaniel on 2024/1/16.
//  Copyright © 2024 Sud.Tech (https://sud.tech). All rights reserved.
//

#import "SudGameBaseEventHandler.h"
#import "QuickStartViewController.h"
NS_ASSUME_NONNULL_BEGIN

/// QuickStart demo实现游戏事件处理模块，接入方可以参照次处理模块，将QuickStartSudGameEventHandler改个名称并实现自己应用的即可
/// QuickStart demo game event processing module, access can consult the processing module, the QuickStartSudGameEventHandler change a name and realize their own application
@interface QuickStartSudGameEventHandler : SudGameBaseEventHandler
@property(nonatomic, weak)QuickStartViewController *vc;
@end

NS_ASSUME_NONNULL_END
