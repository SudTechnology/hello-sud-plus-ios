#import <Foundation/Foundation.h>
#import "SUDReportTypes.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUDReportRecord : NSObject

@property (nonatomic, copy, readonly) NSString *requestId;
@property (nonatomic, assign, readonly) SUDReportPriority priority;
@property (nonatomic, copy, readonly) NSString *payload;
@property (nonatomic, assign, readonly) NSTimeInterval createdAt;

- (instancetype)init NS_UNAVAILABLE;
+ (instancetype)new NS_UNAVAILABLE;

- (instancetype)initWithRequestId:(NSString *)requestId
                         priority:(SUDReportPriority)priority
                          payload:(NSString *)payload
                        createdAt:(NSTimeInterval)createdAt NS_DESIGNATED_INITIALIZER;

- (BOOL)isValid;

@end

NS_ASSUME_NONNULL_END
