#import "SUDADFullscreenViewController.h"
#import <AVFoundation/AVFoundation.h>

NS_ASSUME_NONNULL_BEGIN
@class SUDADCreative;

/// 激励广告界面；方向和页面活动状态由全屏基类管理。
@interface SUDADRewardedVideoViewController : SUDADFullscreenViewController
@property(nonatomic, assign, readonly) BOOL playbackEligible;

- (instancetype)initWithCreative:(SUDADCreative *)creative iconUrl:(NSURL *)iconUrl;

- (void)attachPlayerLayer:(AVPlayerLayer *)layer;

- (void)updateRemaining:(NSTimeInterval)remaining rewarded:(BOOL)rewarded;

- (void)setMuted:(BOOL)muted;

- (void)showEndCard;

@end
NS_ASSUME_NONNULL_END
