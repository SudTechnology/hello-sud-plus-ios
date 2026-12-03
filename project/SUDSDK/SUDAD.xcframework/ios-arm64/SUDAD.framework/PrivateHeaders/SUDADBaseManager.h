#import <Foundation/Foundation.h>
#import "SUDADLoadOperation.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDADBaseManager : NSObject<SUDADCancelable>
@property(nonatomic, strong, nullable) SUDADAdSession *currentSession;
@property(nonatomic, strong, nullable) SUDADLoadOperation *loadOperation;
@property(nonatomic, assign) NSUInteger generation;
@property(nonatomic, assign) BOOL destroyed;

- (void)cancelCurrentLoad;

@end
NS_ASSUME_NONNULL_END
