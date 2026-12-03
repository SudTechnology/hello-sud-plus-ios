#import <Foundation/Foundation.h>
#import "SUDADTasks.h"
#import "SUDADError.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDADCreative, SUDADOpConfig, SUDADRemoteConfig;

@interface SUDADHttpService : NSObject
/// 内部环境入口；按 testEnvironment 选择域名，configuration 区分 /config 与 /request。
@property(nonatomic, copy) NSString * (^endpointProvider)(BOOL testEnvironment, BOOL configuration);
/// 由 SUDAD 编译配置决定，不接受宿主或聚合层覆盖。
@property(nonatomic, assign, readonly) BOOL plaintext;

+ (NSInteger)networkType;

- (id<SUDADCancelable>)requestAd:(NSDictionary *)body
                           appId:(NSString *)appId
                          joinId:(NSString *)joinId
                 testEnvironment:(BOOL)testEnvironment
                         timeout:(NSTimeInterval)timeout
                      completion:(void (^)(SUDADCreative *_Nullable ad, SUDADError *_Nullable error))completion;

- (id<SUDADCancelable>)requestConfig:(SUDADOpConfig *)config
                          completion:(void (^)(SUDADRemoteConfig *_Nullable snapshot))completion;

- (nullable NSDictionary *)encode:(NSDictionary *)body
                            appId:(NSString *)appId
                           joinId:(NSString *)joinId
                          headers:(NSDictionary *_Nullable *_Nonnull)headers;

- (nullable SUDADCreative *)decode:(NSDictionary *)response
                             appId:(NSString *)appId
                            joinId:(NSString *)joinId
                         plaintext:(BOOL)plaintext
                             error:(SUDADError *_Nullable *_Nullable)error;

@end
NS_ASSUME_NONNULL_END
