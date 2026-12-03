#import <Foundation/Foundation.h>
@class SUDADReward, SUDADError;
NS_ASSUME_NONNULL_BEGIN
@protocol SUDADRewardDelegate<NSObject>
@required

- (void)rewardAdDidLoad:(SUDADReward *)ad;

- (void)rewardAdLoadFail:(SUDADReward *)ad withError:(SUDADError *)error;
@optional

- (void)rewardAdDidShow:(SUDADReward *)ad;

- (void)rewardAdDidExpose:(SUDADReward *)ad;

- (void)rewardAdShowFail:(SUDADReward *)ad withError:(SUDADError *)error;

- (void)rewardAdDidClick:(SUDADReward *)ad;

- (void)rewardAd:(SUDADReward *)ad requestOpenGameWithPayload:(NSString *)payload;

- (void)rewardAdVideoDidPlay:(SUDADReward *)ad;

- (void)rewardAdVideoDidPause:(SUDADReward *)ad;

- (void)rewardAdVideoDidMute:(SUDADReward *)ad;

- (void)rewardAdVideoDidUnmute:(SUDADReward *)ad;

- (void)rewardAdVideoDidComplete:(SUDADReward *)ad;

- (void)rewardAdVideoPlayFail:(SUDADReward *)ad withError:(SUDADError *)error;

- (void)rewardAdDidEarnReward:(SUDADReward *)ad rewardInfo:(NSDictionary<NSString *, id> *)rewardInfo;

- (void)rewardAdDidDismiss:(SUDADReward *)ad;

@end
NS_ASSUME_NONNULL_END
