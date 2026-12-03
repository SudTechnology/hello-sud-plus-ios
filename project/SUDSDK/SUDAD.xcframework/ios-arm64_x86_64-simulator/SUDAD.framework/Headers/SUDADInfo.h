#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN

@interface SUDADInfo : NSObject
@property(nonatomic, assign, readonly) NSInteger adType;
@property(nonatomic, copy, readonly) NSString *placementId;
@property(nonatomic, copy, readonly) NSString *joinId;
/// 人民币微元；1 分 = 10,000 微元。
@property(nonatomic, assign, readonly) int64_t ecpm;

- (instancetype)init NS_UNAVAILABLE;

+ (instancetype)new NS_UNAVAILABLE;

@end
NS_ASSUME_NONNULL_END
