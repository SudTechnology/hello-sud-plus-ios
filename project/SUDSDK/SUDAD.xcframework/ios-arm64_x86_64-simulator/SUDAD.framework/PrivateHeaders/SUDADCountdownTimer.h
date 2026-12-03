#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN

@interface SUDADCountdownTimer : NSObject
@property(nonatomic, assign, readonly) NSTimeInterval remainingTime;
@property(nonatomic, copy) NSTimeInterval (^clock)(void);

- (void)startWithDuration:(NSTimeInterval)duration
                     tick:(void (^)(NSTimeInterval remaining))tick
               completion:(dispatch_block_t)completion;

- (void)pause;

- (void)resume;

- (void)cancel;

@end
NS_ASSUME_NONNULL_END
