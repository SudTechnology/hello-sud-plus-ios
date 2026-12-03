//
//  SUDGIAPPBaseballState.m
//  SudMGPWrapper
//
//  Created by kaniel on 2022/7/4.
//

#import "SUDGIAPPBaseballState.h"
#if __has_include(<MJExtension/MJExtension.h>)
#import <MJExtension/MJExtension.h>
#else
#import <MJExtension.h>
#endif

@implementation AppBaseballRankingItemModel
@end

@implementation AppBaseballRankingModel
+ (NSDictionary *)mj_objectClassInArray {
    return @{@"data": AppBaseballRankingItemModel.class};
}
@end

@implementation AppBaseballMyRankingModel
@end

@implementation AppBaseballRangeInfoModel
@end

@implementation AppBaseballTextConfigModel
@end
