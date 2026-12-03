#import <Foundation/Foundation.h>
#import "SUDADInfo.h"
#import "SUDADCreative.h"
#import "SUDADAssetManager.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADAdSession : NSObject
@property(nonatomic, strong) SUDADInfo *info;
@property(nonatomic, strong) SUDADCreative *creative;
@property(nonatomic, strong, nullable) SUDADPreparedAssets *assets;
@property(nonatomic, copy) NSDictionary *context;
@property(nonatomic, assign) NSTimeInterval expiresAt;
@property(nonatomic, assign) BOOL consumed;
@property(nonatomic, assign) BOOL invalidated;
@property(nonatomic, assign) BOOL bidNotified;
@property(nonatomic, strong, nullable) NSNumber *winner;

- (BOOL)isReady;

- (void)invalidate;

@end
NS_ASSUME_NONNULL_END
