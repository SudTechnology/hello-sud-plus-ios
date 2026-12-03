#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN
@protocol SUDADCancelable<NSObject>

- (void)cancel;

@end

@interface SUDADTasks : NSObject

+ (void)onMain:(dispatch_block_t)block;

+ (void)syncMain:(dispatch_block_t)block;

+ (NSTimeInterval)now;

@end

@interface SUDADCancellation : NSObject<SUDADCancelable>
@property(atomic, assign, readonly) BOOL cancelled;

- (instancetype)initWithCancellation:(dispatch_block_t)block;

@end
NS_ASSUME_NONNULL_END
