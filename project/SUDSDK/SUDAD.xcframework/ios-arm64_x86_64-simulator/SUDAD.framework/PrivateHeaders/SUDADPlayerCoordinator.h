#import <Foundation/Foundation.h>
#import "SUDADPlayer.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADPlayerCoordinator : NSObject
@property(nonatomic, strong, readonly) SUDADPlayer *player;

- (void)invalidate;

@end
NS_ASSUME_NONNULL_END
