#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
// Optional Fake-module test controls. The game's fake-local placement ignores these.
@interface SUDMFakeNetworkController : NSObject
+ (void)reset;
+ (void)setScenario:(NSString *)scenario placementId:(NSString *)placementId;
+ (void)setDelayMs:(NSInteger)delayMs placementId:(NSString *)placementId;
+ (void)setPriceCents:(double)priceCents placementId:(NSString *)placementId;
+ (NSDictionary *)behaviorForPlacement:(NSString *)placementId;
+ (NSArray<NSDictionary *> *)events;
+ (void)record:(NSString *)type placementId:(NSString *)placementId value:(double)value;
@end
NS_ASSUME_NONNULL_END
