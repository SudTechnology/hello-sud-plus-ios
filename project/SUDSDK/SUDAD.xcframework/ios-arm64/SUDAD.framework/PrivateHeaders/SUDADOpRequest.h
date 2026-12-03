#import <Foundation/Foundation.h>
#import "SUDADRequest.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDReportContext;

@interface SUDADOpRequest : SUDADRequest
@property(nonatomic, copy, nullable) NSString *joinId;
@property(nonatomic, copy, nullable) NSString *lastJoinId;
@property(nonatomic, strong, nullable) SUDReportContext *reportContext;
@property(nonatomic, strong, nullable) NSNumber *floorPriceMicros;
@property(nonatomic, assign) NSInteger biddingType;
@property(nonatomic, copy, nullable) NSString *gameAdUnitId;
@property(nonatomic, strong, nullable) NSNumber *subjectId;

@end
NS_ASSUME_NONNULL_END
