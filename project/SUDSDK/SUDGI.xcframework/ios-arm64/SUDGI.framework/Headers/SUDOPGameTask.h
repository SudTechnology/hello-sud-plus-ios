//
//  SUDOPGameTask.h
//  Pods
//
//  Created by kaniel on 3/11/26.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "SUDOPCommon.h"
NS_ASSUME_NONNULL_BEGIN
/// Safe, localized stage attached to completion errors when loading diagnostics are enabled.
FOUNDATION_EXPORT NSString *const kSUDOPGameLoadingStageDescriptionErrorKey;
/**
 * Protocol for managing a game-related task instance.
 * Provides control over the lifecycle of asynchronous operations such as pre-loading.
 */
@protocol SUDOPGameTask <NSObject>

/**
 * Cancels the ongoing task and releases associated resources.
 */
- (void)destroy;
@optional
/// Explicitly overrides this task’s SDK configuration snapshot; UI updates occur on the main thread.
/// May be set immediately after startGame returns, including when a cached result completed synchronously.
- (void)setLoadingDebugEnabled:(BOOL)enabled;
@end
NS_ASSUME_NONNULL_END
