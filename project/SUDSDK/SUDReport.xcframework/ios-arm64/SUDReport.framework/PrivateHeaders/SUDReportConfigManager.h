#import <Foundation/Foundation.h>
#import "SUDReportConfig.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUDReportConfigManager : NSObject

@property(nonatomic, strong, readonly) SUDReportConfig *snapshot;

- (instancetype)init;

- (void)initializeWithURL:(NSString *)url
                    headers:(NSDictionary<NSString *, NSString *> *)headers
                      changed:(void (^_Nullable)(SUDReportConfig *config))changed;
- (void)close;

@end

NS_ASSUME_NONNULL_END
