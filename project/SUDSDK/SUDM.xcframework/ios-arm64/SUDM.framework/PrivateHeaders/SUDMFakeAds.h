#import "SUDMStrategyResolver.h"
#import "SUDMBannerAdView.h"
#import "SUDMInterstitialAd.h"
#import "SUDMRewardedVideoAd.h"
#import "SUDMAppOpenAd.h"

@interface SUDMFakeAds : NSObject
+ (SUDMAdUnitStrategy *)strategyForAdType:(SUDMAdType)adType gameAdUnitId:(NSString *)gameAdUnitId;
+ (BOOL)isFrequencyExempt:(SUDMAdUnitStrategy *)strategy;
@end
@interface SUDMBannerAdView (SUDMFakeAds)
- (BOOL)restoreFakeBannerIfShown;
- (instancetype)initWithAdUnitID:(NSString *)adUnitID delegate:(id<SUDMBannerAdViewDelegate>)delegate fakeAdsEnabled:(BOOL)enabled;
@end

@interface SUDMInterstitialAd (SUDMFakeAds)
- (instancetype)initWithAdUnitID:(NSString *)adUnitID delegate:(id<SUDMInterstitialAdDelegate>)delegate fakeAdsEnabled:(BOOL)enabled;
@end

@interface SUDMRewardedVideoAd (SUDMFakeAds)
- (instancetype)initWithAdUnitID:(NSString *)adUnitID delegate:(id<SUDMRewardedVideoAdDelegate>)delegate fakeAdsEnabled:(BOOL)enabled;
@end

@interface SUDMAppOpenAd (SUDMFakeAds)
- (instancetype)initWithAdUnitID:(NSString *)adUnitID delegate:(id<SUDMAppOpenAdDelegate>)delegate fakeAdsEnabled:(BOOL)enabled;
@end
