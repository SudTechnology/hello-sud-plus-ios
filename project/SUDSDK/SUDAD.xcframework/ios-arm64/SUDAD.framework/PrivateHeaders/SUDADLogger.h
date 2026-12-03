#import <Foundation/Foundation.h>
#import "SUDADError.h"

NS_ASSUME_NONNULL_BEGIN

/// Uses the existing SUDCoreKit logger and its level switch; never logs request/response bodies.
@interface SUDADLogger : NSObject

+ (void)recordStage:(NSString *)stage
             joinId:(nullable NSString *)joinId
             fields:(nullable NSDictionary *)fields
              error:(nullable SUDADError *)error;

@end

NS_ASSUME_NONNULL_END
