#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
/// Immutable SDK options. Loading tasks capture their own snapshot when created.
@interface SUDOPSdkConfig : NSObject<NSCopying>
@property(nonatomic, assign, readonly) BOOL debugEnabled;
/// Defaults to NO. Configuration may be set before SDK initialization.
- (instancetype)init;
- (instancetype)initWithDebugEnabled:(BOOL)debugEnabled NS_DESIGNATED_INITIALIZER;
@end
NS_ASSUME_NONNULL_END
