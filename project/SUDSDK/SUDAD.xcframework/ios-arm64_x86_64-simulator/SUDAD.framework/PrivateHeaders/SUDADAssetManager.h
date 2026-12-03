#import <Foundation/Foundation.h>
#import "SUDADTasks.h"
#import "SUDADError.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDADCreative;

@interface SUDADAssetLease : NSObject
@property(nonatomic, strong, readonly) NSURL *url;
@property(nonatomic, assign, readonly) NSTimeInterval duration;
@property(nonatomic, assign, readonly) NSInteger cacheType;

- (void)releaseLease;

@end

@interface SUDADPreparedAssets : NSObject
@property(nonatomic, strong) SUDADAssetLease *video;
@property(nonatomic, strong) SUDADAssetLease *icon;

- (void)releaseAssets;

@end

@interface SUDADAssetManager : NSObject
@property(atomic, assign) int64_t imageCapacity;
@property(atomic, assign) int64_t videoCapacity;

- (instancetype)initWithRoot:(NSURL *)root;

- (id<SUDADCancelable>)prepareAssets:(SUDADCreative *)creative
                            deadline:(NSTimeInterval)deadline
                       downloadEvent:(void (^_Nullable)(BOOL video,
                                                        NSInteger cacheType,
                                                        NSTimeInterval elapsed,
                                                        SUDADError *_Nullable error))downloadEvent
                          completion:
                              (void (^)(SUDADPreparedAssets *_Nullable assets, SUDADError *_Nullable error))completion;

- (void)cancelAllDownloads;

- (void)validateAssets:(SUDADPreparedAssets *)assets completion:(void (^)(BOOL valid))completion;

@end
NS_ASSUME_NONNULL_END
