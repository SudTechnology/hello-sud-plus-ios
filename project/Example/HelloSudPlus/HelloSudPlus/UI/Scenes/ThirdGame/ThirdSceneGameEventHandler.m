//
//  ThirdSceneGameEventHandler.m
//  HelloSudPlus
//
//  Created by kaniel on 6/27/25.
//  Copyright © 2025 Sud.Tech (https://sud.tech). All rights reserved.
//

#import "ThirdSceneGameEventHandler.h"

@implementation ThirdSceneGameEventHandler

- (NSArray *)filterTypeArr {
    return @[
        @(SceneTypeGameCategoryBetting),@(SceneTypeGameCategoryLingxian),@(SceneTypeGameCategoryHotGame)
    ];
}


- (GameViewInfoModel *)onGetGameViewInfo {
    NSInteger sceneType = self.vc.enterModel.sceneType;
    if ([self.filterTypeArr containsObject:@(sceneType)]) {
        GameViewInfoModel *m = [super onGetGameViewInfo];
        m.view_game_rect.top = 0;
        m.view_game_rect.left = 0;
        m.view_game_rect.right = 0;
        m.view_game_rect.bottom = 0;
        return m;
    }
    return [super onGetGameViewInfo];
}
@end
