#import "SUDReportManager.h"
#import "SUDReportContextRegistry.h"

NS_ASSUME_NONNULL_BEGIN

@protocol SUDReportHeaderProvider <NSObject>

/// Returns source identity and custom headers. Report snapshots and validates the result.
- (NSDictionary<NSString *, NSString *> *)reportHeadersForSource:(SUDReportSource)source;

@end

/// Internal integration points used by SDK-owned source adapters.
@interface SUDReportManager (SUDReportInternal)
- (BOOL)initializedTestEnvironment;
/// 主 FQS 下发的完整 et.fqs；无有效地址时保留缓存，不请求备用接口。
+ (void)updateConfigURL:(nullable NSString *)url;

/// 读取既有网络监测快照，0 表示未知；不等待上报调度队列。
+ (NSInteger)networkTypeSnapshot;

+ (void)setContextProvider:(nullable id<SUDReportContextProvider>)provider;
+ (void)setHeaderProvider:(id<SUDReportHeaderProvider>)provider forSource:(SUDReportSource)source;

/// 异步注册快照提供者，与后续上报共用队列顺序，不阻塞调用线程。
+ (void)enqueueHeaderProvider:(id<SUDReportHeaderProvider>)provider forSource:(SUDReportSource)source;
+ (void)clearHeaderProvider:(id<SUDReportHeaderProvider>)provider forSource:(SUDReportSource)source;
+ (void)flushSource:(SUDReportSource)source;

@end

NS_ASSUME_NONNULL_END
