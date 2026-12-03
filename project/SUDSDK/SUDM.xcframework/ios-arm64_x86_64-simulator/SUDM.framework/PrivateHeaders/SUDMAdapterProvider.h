#import <Foundation/Foundation.h>
#import "SUDMBaseAdapter.h"
#import "SUDMAdCommon.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUDMAdapterNetwork : NSObject

@property (nonatomic, assign, readonly) SUDMAdNetworkID networkId;
@property (nonatomic, copy, readonly) NSString *name;

- (instancetype)initWithNetworkId:(SUDMAdNetworkID)networkId
                             name:(NSString *)name NS_DESIGNATED_INITIALIZER;
- (instancetype)init NS_UNAVAILABLE;

@end

/// Adapter 的业务声明和直接构造入口。注册阶段不得初始化三方 SDK 或执行 IO。
@interface SUDMAdapterProvider : NSObject

- (NSArray<SUDMAdapterNetwork *> *)networks;
- (nullable SUDMBaseAdapter *)createSdkAdapter;
- (nullable SUDMBaseAdapter *)createBannerAdapter;
- (nullable SUDMBaseAdapter *)createRewardedAdapter;
- (nullable SUDMBaseAdapter *)createInterstitialAdapter;
- (nullable SUDMBaseAdapter *)createNativeAdapter;
- (nullable SUDMBaseAdapter *)createAppOpenAdapter;

@end

NS_ASSUME_NONNULL_END
