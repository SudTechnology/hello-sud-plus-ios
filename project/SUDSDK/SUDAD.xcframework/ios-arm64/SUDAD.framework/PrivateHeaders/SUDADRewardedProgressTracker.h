#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN

@interface SUDADRewardedProgressTracker : NSObject
@property(nonatomic, assign) NSTimeInterval threshold;
@property(nonatomic, assign, readonly) NSTimeInterval effectiveElapsed;
@property(nonatomic, assign, readonly) BOOL rewarded;
@property(nonatomic, copy) NSTimeInterval (^clock)(void);

- (BOOL)updatePosition:(NSTimeInterval)position playing:(BOOL)playing tail:(BOOL)tail eligible:(BOOL)eligible;

- (void)pause;

@end
NS_ASSUME_NONNULL_END
