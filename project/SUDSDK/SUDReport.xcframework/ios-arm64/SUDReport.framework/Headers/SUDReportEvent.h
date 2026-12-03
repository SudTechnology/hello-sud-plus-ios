#import <Foundation/Foundation.h>
#import "SUDReportTypes.h"

NS_ASSUME_NONNULL_BEGIN

@class SUDReportContext;

/// Immutable snapshot of one business event; source and priority belong to the submission.
@interface SUDReportEvent : NSObject

@property (nonatomic, copy, readonly) NSString *event;
@property (nonatomic, copy, readonly) NSDictionary<NSString *, id> *bizInfo;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

- (instancetype)initWithEventName:(NSString *)event
                           bizInfo:(nullable NSDictionary<NSString *, id> *)bizInfo;

/// Uses the supplied immutable context even if another game becomes active before submission.
- (instancetype)initWithEventName:(NSString *)event
                          bizInfo:(nullable NSDictionary<NSString *, id> *)bizInfo
                          context:(nullable SUDReportContext *)context;

/// Obtains a fresh context snapshot from the provider configured in SUDReportManager on every call.
- (nullable NSDictionary<NSString *, id> *)reportDictionaryForSource:(SUDReportSource)source;

@end

NS_ASSUME_NONNULL_END
