#import <Foundation/Foundation.h>
#import "SUDADBaseManager.h"
#import "SUDADReward.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDADRewardedSession;

@interface SUDADRewardManager : SUDADBaseManager
@property(nonatomic, weak) SUDADReward *owner;
@property(nonatomic, strong, readonly, nullable) SUDADInfo *info;

- (instancetype)initWithRequest:(SUDADRequest *)request;

- (void)load;

- (BOOL)isReady;

- (void)show:(nullable UIViewController *)controller;

- (void)bid:(int64_t)price win:(BOOL)win;

@end
NS_ASSUME_NONNULL_END
