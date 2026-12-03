#import <Foundation/Foundation.h>
#import "SUDReportTypes.h"
#import "SUDReportEvent.h"
#import "SUDReportContextRegistry.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUDReportInitOptions : NSObject
@property(nonatomic, assign) BOOL testEnvironment;
@property(nonatomic, weak) id<SUDReportContextProvider> contextProvider;
@end

@interface SUDReportManager : NSObject

@property(atomic, strong, readonly) SUDReportInitOptions *reportInitOptions;

+ (instancetype)sharedManager;

+ (void)initializeWithOptions:(SUDReportInitOptions *)options;

+ (void)reportFromSource:(SUDReportSource)source
                priority:(SUDReportPriority)priority
                 payload:(NSString *)payload;

+ (void)reportFromSource:(SUDReportSource)source
                priority:(SUDReportPriority)priority
                   event:(SUDReportEvent *)event;

/// Sets in-memory custom headers for a source. They are not persisted; pass nil to clear them.
/// x-sud-env only overrides config requests and is omitted from event uploads.
+ (void)setAdditionalHeaders:(nullable NSDictionary<NSString *, NSString *> *)headers
                  forSource:(SUDReportSource)source;

/// Stops accepting events until the next explicit initializeWithOptions: call.
/// Uploads already in flight are allowed to finish.
+ (void)close;

/// Same as close; invokes completion after in-flight uploads finish and resources are closed.
+ (void)closeWithCompletion:(nullable dispatch_block_t)completion;

@end

NS_ASSUME_NONNULL_END
