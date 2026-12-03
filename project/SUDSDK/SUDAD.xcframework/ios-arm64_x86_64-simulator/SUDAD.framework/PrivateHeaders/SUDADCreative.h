#import <Foundation/Foundation.h>
#import "SUDADError.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADCreative : NSObject
@property(nonatomic, copy, readonly) NSDictionary *raw;
@property(nonatomic, copy, readonly) NSString *ids;
@property(nonatomic, copy, readonly) NSString *dspId;
@property(nonatomic, assign, readonly) int64_t ecpmMicros;
@property(nonatomic, copy, readonly) NSString *videoUrl;
@property(nonatomic, copy, readonly) NSString *iconUrl;
@property(nonatomic, copy, readonly) NSString *videoMd5;
@property(nonatomic, copy, readonly) NSString *iconMd5;
@property(nonatomic, copy, readonly) NSString *title;
@property(nonatomic, copy, readonly) NSString *subtitle;
@property(nonatomic, copy, readonly) NSString *cta;
@property(nonatomic, copy, readonly) NSString *gameId;
@property(nonatomic, assign, readonly) NSTimeInterval rewardSeconds;

+ (nullable instancetype)parse:(nullable NSDictionary *)dictionary error:(SUDADError *_Nullable *_Nullable)error;

+ (BOOL)isInteger:(id)value;

+ (BOOL)isAssetUrl:(NSString *)value;

@end
NS_ASSUME_NONNULL_END
