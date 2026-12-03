//
//  SUDMAdapterRegistry.h
//  SUDM
//
//  广告网络类型 → Adapter Provider 注册表
//

#import <Foundation/Foundation.h>
#import "SUDMAdapterProvider.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUDMAdapterRegistry : NSObject

+ (BOOL)registerAdapterProvider:(SUDMAdapterProvider *)provider;
+ (BOOL)isRegisteredNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMAdapterProvider *)providerForNetwork:(SUDMAdNetworkID)networkId;
+ (NSArray<SUDMAdapterNetwork *> *)networksForNetwork:(SUDMAdNetworkID)networkId;

+ (nullable NSString *)networkNameForId:(SUDMAdNetworkID)networkId;

+ (nullable SUDMBaseAdapter *)createSdkAdapterForNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMBaseAdapter *)createBannerAdapterForNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMBaseAdapter *)createRewardedAdapterForNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMBaseAdapter *)createInterstitialAdapterForNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMBaseAdapter *)createNativeAdapterForNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMBaseAdapter *)createAppOpenAdapterForNetwork:(SUDMAdNetworkID)networkId;
+ (nullable SUDMBaseAdapter *)createAdapterForNetwork:(SUDMAdNetworkID)networkId
                                               adType:(SUDMAdType)adType;

@end

NS_ASSUME_NONNULL_END
