#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM(NSInteger, SUDADErrorCode) {
    kSUDADErrorUnknown = -31000,
    kSUDADErrorNotConfigured = -31002,
    kSUDADErrorInvalidResponse = -31003,
    kSUDADErrorAssetFailed = -31004,
    kSUDADErrorNoFill = -31005,
    kSUDADErrorLoadTimeout = -31006,
    kSUDADErrorShowFailed = -31007
};

@interface SUDADError : NSObject
@property(nonatomic, assign, readonly) NSInteger code;
@property(nonatomic, copy, readonly) NSString *message;

+ (instancetype)errorWithCode:(NSInteger)code message:(NSString *)message;

@end
NS_ASSUME_NONNULL_END
