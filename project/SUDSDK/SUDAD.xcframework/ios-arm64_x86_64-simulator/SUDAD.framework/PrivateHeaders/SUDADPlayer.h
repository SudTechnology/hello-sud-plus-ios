#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
NS_ASSUME_NONNULL_BEGIN
@class SUDADPlayer;

@interface SUDADPlaybackSession : NSObject
@property(nonatomic, strong) NSURL *url;
@property(nonatomic, copy, nullable) NSString *joinId;
@property(nonatomic, assign) NSTimeInterval position;
@property(nonatomic, assign) NSTimeInterval duration;
@property(nonatomic, assign) BOOL muted;
@property(nonatomic, assign) BOOL ended;
@property(nonatomic, assign) BOOL failed;
@property(nonatomic, copy, nullable) void (^event)(NSString *event, NSTimeInterval position);

@end

/// 单一 AVPlayer，由 SDK 所有者创建；所有操作及事件在主线程。
@interface SUDADPlayer : NSObject
@property(nonatomic, strong, readonly) AVPlayer *avPlayer;
@property(nonatomic, strong, readonly, nullable) AVPlayerLayer *layer;
@property(nonatomic, strong, readonly, nullable) SUDADPlaybackSession *activeSession;

- (void)activate:(SUDADPlaybackSession *)session;

- (void)pauseSession:(SUDADPlaybackSession *)session;

- (void)setMuted:(BOOL)muted session:(SUDADPlaybackSession *)session;

- (void)releaseSession:(SUDADPlaybackSession *)session;

- (void)invalidate;

@end
NS_ASSUME_NONNULL_END
