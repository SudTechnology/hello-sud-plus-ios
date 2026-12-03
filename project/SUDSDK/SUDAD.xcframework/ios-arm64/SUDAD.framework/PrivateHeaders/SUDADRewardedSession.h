#import <Foundation/Foundation.h>
#import "SUDADPlayer.h"
#import "SUDADRewardedProgressTracker.h"
#import "SUDADRewardedVideoViewController.h"
#import <SUDCoreKit/SUDTimer.h>
#import "SUDADCountdownTimer.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADRewardedSession : NSObject
@property(nonatomic, strong) SUDADPlaybackSession *playback;
@property(nonatomic, strong) SUDADRewardedProgressTracker *progress;
@property(nonatomic, strong) SUDADRewardedVideoViewController *controller;
@property(nonatomic, strong) SUDTimer *timer;
@property(nonatomic, strong) SUDADCountdownTimer *presentationTimer;
@property(nonatomic, assign) BOOL shown;
@property(nonatomic, assign) BOOL exposed;
@property(nonatomic, assign) BOOL closed;
@property(nonatomic, assign) BOOL visible;
@property(nonatomic, assign) BOOL playing;
@property(nonatomic, assign) BOOL tail;
@property(nonatomic, assign) BOOL playbackFinished;
@property(nonatomic, assign) BOOL audioPaused;
@property(nonatomic, assign) NSTimeInterval lastClick;
@property(nonatomic, assign) BOOL clicked;

@end
NS_ASSUME_NONNULL_END
