#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^SUDReportHttpServiceCompletion)(NSDictionary *_Nullable response, NSError *_Nullable error);
typedef void (^SUDReportHTTPPostCompletion)(NSDictionary *_Nullable response, NSError *_Nullable error);

@interface SUDReportHttpService : NSObject

- (void)getRequestWithURL:(NSString *)urlString
                  headers:(nullable NSDictionary<NSString *, NSString *> *)headers
                requestId:(nullable NSString *)requestId
               completion:(SUDReportHttpServiceCompletion)completion;
- (nullable dispatch_block_t)postJSONToURL:(NSString *)urlString
                                parameters:(NSDictionary *)parameters
                                   headers:(nullable NSDictionary<NSString *, NSString *> *)headers
                                 requestId:(nullable NSString *)requestId
                                completion:(SUDReportHTTPPostCompletion)completion;
- (void)cancel;
- (void)close;

@end

NS_ASSUME_NONNULL_END
