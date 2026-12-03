#import <Foundation/Foundation.h>
#import "SUDReportOptions.h"
#import "SUDReportRecord.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, SUDReportNormalCollectPolicy) {
    kSUDReportNormalCollectPolicyUpload = 1,
    kSUDReportNormalCollectPolicyStoreOnly = 2,
};

FOUNDATION_EXPORT NSString *const kSUDReportDefaultModuleName;

@interface SUDReportUploadEndpoint : NSObject<NSCopying>

@property(nonatomic, copy, readonly) NSArray<NSString *> *uploadImportantURLs;
@property(nonatomic, copy, readonly) NSArray<NSString *> *uploadNormalURLs;
+ (instancetype)endpointWithImportantURLs:(NSArray<NSString *> *)importantURLs
                               normalURLs:(NSArray<NSString *> *)normalURLs;

@end

@interface SUDReportConfig : NSObject<NSCopying>

@property(nonatomic, copy, readonly) NSArray<NSString *> *uploadImportantURLs;
@property(nonatomic, copy, readonly) NSArray<NSString *> *uploadNormalURLs;
@property(nonatomic, copy, readonly) NSDictionary<NSString *, SUDReportUploadEndpoint *> *moduleEndpoints;
@property(nonatomic, assign, readonly, getter=isRealtimeEnabled) BOOL realtimeEnabled;
@property(nonatomic, assign, readonly) NSInteger batchThreshold;
@property(nonatomic, assign, readonly) NSInteger maxUploadCount;
@property(nonatomic, assign, readonly) NSTimeInterval flushIntervalMs;
@property(nonatomic, assign, readonly) NSTimeInterval timeoutMs;
@property(nonatomic, copy, readonly) NSArray<NSNumber *> *retryDelaysMs;
@property(nonatomic, assign, readonly) double retryJitterRatio;
@property(nonatomic, assign, readonly) NSInteger maxCacheCount;
@property(nonatomic, assign, readonly) NSTimeInterval retentionMs;
@property(nonatomic, assign, readonly) SUDReportNormalCollectPolicy normalCollectPolicy;
@property(nonatomic, assign, readonly) NSInteger sampleType;

+ (instancetype)defaultConfig;
+ (nullable instancetype)configWithDictionary:(NSDictionary *)dictionary;

- (SUDReportOptions *)reportOptions;
- (NSArray<NSString *> *)uploadURLsForPriority:(SUDReportPriority)priority;
- (NSArray<NSString *> *)uploadURLsForSource:(SUDReportSource)source priority:(SUDReportPriority)priority;
- (NSArray<NSString *> *)uploadURLsForModule:(NSString *)moduleName priority:(SUDReportPriority)priority;
- (NSDictionary *)dictionaryValue;
- (NSString *)jsonString;

@end

NS_ASSUME_NONNULL_END
