#import "SUDADConfig.h"
#import "SUDADRequest.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDReportContext;

/// 聚合专用参数工厂，返回公共基础类型；普通宿主无需使用。
@interface SUDADMediation : NSObject

+ (NSTimeInterval)loadTimeoutInterval;

+ (SUDADConfig *)configWithAppId:(NSString *)appId
                         opAppId:(nullable NSString *)opAppId
                 testEnvironment:(BOOL)testEnvironment
                           debug:(BOOL)debug;

+ (SUDADRequest *)requestWithPlacementId:(NSString *)placementId
                                  joinId:(nullable NSString *)joinId
                              lastJoinId:(nullable NSString *)lastJoinId
                        floorPriceMicros:(int64_t)floorPriceMicros
                             biddingType:(NSInteger)biddingType;

/// Preserves the mediation load context across delayed source scheduling.
+ (SUDADRequest *)requestWithPlacementId:(NSString *)placementId
                                  joinId:(nullable NSString *)joinId
                              lastJoinId:(nullable NSString *)lastJoinId
                        floorPriceMicros:(int64_t)floorPriceMicros
                             biddingType:(NSInteger)biddingType
                           reportContext:(nullable SUDReportContext *)reportContext;

+ (SUDADRequest *)requestWithPlacementId:(NSString *)placementId
                                  joinId:(nullable NSString *)joinId
                              lastJoinId:(nullable NSString *)lastJoinId
                        floorPriceMicros:(int64_t)floorPriceMicros
                             biddingType:(NSInteger)biddingType
                           reportContext:(nullable SUDReportContext *)reportContext
                            gameAdUnitId:(nullable NSString *)gameAdUnitId
                               subjectId:(nullable NSNumber *)subjectId;

+ (SUDADConfig *)configWithAppId:(NSString *)appId
                         opAppId:(nullable NSString *)opAppId
                 testEnvironment:(BOOL)testEnvironment
                           debug:(BOOL)debug
                       subjectId:(nullable NSNumber *)subjectId;

@end
NS_ASSUME_NONNULL_END
