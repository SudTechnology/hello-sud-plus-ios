#import <Foundation/Foundation.h>
#import "SUDADRemoteConfig.h"
#import "SUDADHttpService.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDADOpConfig;

@interface SUDADConfigStore : NSObject
@property(nonatomic, strong, readonly) SUDADRemoteConfig *snapshot;

- (instancetype)initWithConfig:(SUDADOpConfig *)config service:(SUDADHttpService *)service;

- (void)start;

- (void)invalidate;

@end
NS_ASSUME_NONNULL_END
