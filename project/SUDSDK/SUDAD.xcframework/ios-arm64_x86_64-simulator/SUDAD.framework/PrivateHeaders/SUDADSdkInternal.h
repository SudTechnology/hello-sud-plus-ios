#import "SUDADSdk.h"
@class SUDADRuntime, SUDADPlayerCoordinator;
NS_ASSUME_NONNULL_BEGIN

@interface SUDADSdk ()
@property(nonatomic, strong) SUDADRuntime *runtime;
@property(nonatomic, strong, nullable) SUDADPlayerCoordinator *playerCoordinator;

@end

NS_ASSUME_NONNULL_END
