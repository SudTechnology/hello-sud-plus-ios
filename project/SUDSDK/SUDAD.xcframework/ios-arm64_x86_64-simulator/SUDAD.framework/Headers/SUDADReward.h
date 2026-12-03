#import <UIKit/UIKit.h>
#import "SUDADRequest.h"
#import "SUDADInfo.h"
#import "SUDADRewardDelegate.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADReward : NSObject

- (instancetype)initRequest:(SUDADRequest *)request;

- (instancetype)init NS_UNAVAILABLE;

+ (instancetype)new NS_UNAVAILABLE;
@property(nonatomic, weak, nullable) id<SUDADRewardDelegate> delegate;
@property(nonatomic, strong, readonly, nullable) SUDADInfo *info;

- (void)loadAd;

- (BOOL)isReady;

- (void)showAd:(nullable UIViewController *)rootViewController;

- (void)bidWin:(int64_t)winningPriceMicros;

- (void)bidLoss:(int64_t)winningPriceMicros;

- (void)destroy;

@end
NS_ASSUME_NONNULL_END
