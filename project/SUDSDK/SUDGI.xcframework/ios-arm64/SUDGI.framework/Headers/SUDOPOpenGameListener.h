#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

/// App-level navigation. The host owns page changes and the previous game's lifecycle.
@protocol SUDOPOpenGameListener<NSObject>
/// Called on the main thread. The host can call startGameByPayload to start the requested game.
- (void)onRequestOpenGameByPayload:(NSString *)payload;
@end

NS_ASSUME_NONNULL_END
