#import <Foundation/Foundation.h>
#import "SUDADRuntime.h"
#import "SUDADAdSession.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADLoadOperation : NSObject<SUDADCancelable>

- (instancetype)initWithRuntime:(SUDADRuntime *)runtime context:(NSDictionary *)context;

- (void)startWithCompletion:(void (^)(SUDADAdSession *_Nullable session, SUDADError *_Nullable error))completion;

@end
NS_ASSUME_NONNULL_END
