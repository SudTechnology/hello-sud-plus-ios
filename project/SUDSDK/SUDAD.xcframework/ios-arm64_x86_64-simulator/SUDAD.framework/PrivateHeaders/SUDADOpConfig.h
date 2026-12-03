#import <Foundation/Foundation.h>
#import "SUDADConfig.h"
NS_ASSUME_NONNULL_BEGIN

/// 仅聚合适配模块使用，不由 umbrella header 导出。
@interface SUDADOpConfig : SUDADConfig
@property(nonatomic, assign) BOOL testEnvironment;
@property(nonatomic, copy) NSString *opAppId;
@property(nonatomic, strong, nullable) NSNumber *subjectId;

@end
NS_ASSUME_NONNULL_END
