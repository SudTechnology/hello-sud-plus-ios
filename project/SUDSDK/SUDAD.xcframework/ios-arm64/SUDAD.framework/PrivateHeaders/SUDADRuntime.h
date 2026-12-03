#import <Foundation/Foundation.h>
#import "SUDADOpConfig.h"
#import "SUDADConfigStore.h"
#import "SUDADAssetManager.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADRuntime : NSObject
@property(nonatomic, strong, readonly, nullable) SUDADOpConfig *config;
@property(nonatomic, strong, readonly, nullable) SUDADConfigStore *configStore;
@property(nonatomic, strong) SUDADHttpService *httpService;
@property(nonatomic, strong, readonly) SUDADAssetManager *assetManager;
@property(nonatomic, assign, readonly) NSUInteger generation;
@property(nonatomic, assign, readonly) BOOL initialized;

- (nullable SUDADError *)start:(nullable SUDADConfig *)config;

- (void)uninit;

- (void)registerAd:(id<SUDADCancelable>)ad;

- (BOOL)admitPlacement:(NSString *)placementId interval:(NSTimeInterval)interval;

@end
NS_ASSUME_NONNULL_END
