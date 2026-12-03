#import <Foundation/Foundation.h>
#import "SUDADConfig.h"
#import "SUDADError.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADSdk : NSObject

+ (instancetype)sharedInstance;

- (instancetype)init NS_UNAVAILABLE;

+ (instancetype)new NS_UNAVAILABLE;

/// 本地初始化结果在主线程交付，不等待远端配置。
+ (void)start:(SUDADConfig *)config completion:(nullable void (^)(BOOL success, SUDADError *_Nullable error))completion;

+ (void)uninit;

+ (BOOL)isInitialized;

+ (NSString *)sdkVersion;

@end
NS_ASSUME_NONNULL_END
