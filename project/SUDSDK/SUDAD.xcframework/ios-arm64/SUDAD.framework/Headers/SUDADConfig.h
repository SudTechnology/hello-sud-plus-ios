#import <Foundation/Foundation.h>
NS_ASSUME_NONNULL_BEGIN

@interface SUDADConfig : NSObject<NSCopying>
@property(nonatomic, copy) NSString *appId;
/// OP 初始化返回的包标识。缺失时使用默认配置，埋点省略 bundle_key。
@property(nonatomic, copy, nullable) NSString *bundleKey;
/// 保留兼容字段，不控制传输加密；SUDAD 的 Debug 构建明文收发，Release 构建加密收发。
@property(nonatomic, assign) BOOL debug;

@end
NS_ASSUME_NONNULL_END
