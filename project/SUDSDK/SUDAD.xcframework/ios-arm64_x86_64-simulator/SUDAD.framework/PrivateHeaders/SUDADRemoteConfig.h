#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN

@interface SUDADRemoteConfig : NSObject
@property(nonatomic, assign, readonly) NSTimeInterval requestTimeout;
@property(nonatomic, assign, readonly) NSTimeInterval materialTimeout;
@property(nonatomic, assign, readonly) NSTimeInterval requestInterval;
@property(nonatomic, assign, readonly) NSTimeInterval expiry;
@property(nonatomic, assign, readonly) int64_t imageCapacity;
@property(nonatomic, assign, readonly) int64_t videoCapacity;
@property(nonatomic, copy, readonly) NSDictionary *dictionary;

+ (instancetype)defaults;

+ (nullable instancetype)parse:(nullable NSDictionary *)dictionary;

@end
NS_ASSUME_NONNULL_END
