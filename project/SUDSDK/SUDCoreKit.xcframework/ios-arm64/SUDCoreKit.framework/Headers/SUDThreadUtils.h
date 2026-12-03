//
// Created by guanghui on 2021/10/29.
//

#import <Foundation/Foundation.h>


@interface SUDThreadUtils : NSObject
+(bool)checkUIThread;
+(void)postUITask:(dispatch_block_t) block;
+(void)postDelayedUITask:(dispatch_block_t) block delayMs:(int64_t) delayMs;
/// 主线程线程安全
/// @param block 回调
+ (void)safeMainThreadSync:(dispatch_block_t)block;
/// 异步主线程线程安全
/// @param block 回调
+ (void)safeMainThreadAsync:(dispatch_block_t)block;
@end
