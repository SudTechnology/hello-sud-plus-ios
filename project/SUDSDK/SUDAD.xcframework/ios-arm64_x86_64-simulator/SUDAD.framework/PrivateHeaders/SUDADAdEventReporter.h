#import <Foundation/Foundation.h>
#import "SUDADCreative.h"
NS_ASSUME_NONNULL_BEGIN
@class SUDADOpConfig, SUDReportContext;

@interface SUDADAdEventReporter : NSObject

+ (void)configure:(SUDADOpConfig *)config;

+ (NSDictionary *)commonSnapshot;

+ (NSDictionary *)commonSnapshotWithContext:(nullable SUDReportContext *)context;

+ (NSDictionary *)build:(NSString *)event
                context:(NSDictionary *)context
               creative:(nullable SUDADCreative *)creative
                 winner:(nullable NSNumber *)winner
                 fields:(nullable NSDictionary *)fields
                  error:(nullable SUDADError *)error;

+ (void)record:(NSString *)event
       context:(NSDictionary *)context
      creative:(nullable SUDADCreative *)creative
        winner:(nullable NSNumber *)winner
        fields:(nullable NSDictionary *)fields
         error:(nullable SUDADError *)error;

@end
NS_ASSUME_NONNULL_END
