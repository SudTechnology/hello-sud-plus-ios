#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/// 全屏广告容器，不持有素材、播放器或奖励状态。所有调用均在主线程执行。
/// 默认锁定竖屏；子类可覆写 UIKit 的方向方法提供其他方向策略。
@interface SUDADFullscreenViewController : UIViewController
/// 通用生命周期事件：visible、hidden、terminate；子类可发送自身的交互事件。
@property(nonatomic, copy, nullable) void (^event)(NSString *event);
@property(nonatomic, assign, readonly) BOOL contentActive;
@property(nonatomic, assign, readonly, getter=isInvalidated) BOOL invalidated;

/// 子类活动状态钩子，用于暂停或恢复自己的内容；不负责向宿主发送事件。
- (void)contentActivityDidChange:(BOOL)active;

/// 子类在内容展示条件变化后，可主动刷新活动状态。
- (void)updateContentActivity;

/// 停止通知监听和事件回调；子类清理自身资源时须调用 super。
- (void)invalidate NS_REQUIRES_SUPER;

@end
NS_ASSUME_NONNULL_END
