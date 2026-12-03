//
//  SUDMHttpService.h
//  SUDM
//
//  Created by kaniel on 7/23/26.
//

#import <Foundation/Foundation.h>
#import <SUDCoreKit/SUDAdBridgeDefines.h>
#import "SUDCoreKit.h"
#import "SUDMHttpReqModels.h"
#import "SUDMHttpRespModels.h"
NS_ASSUME_NONNULL_BEGIN

@interface SUDMHttpService : NSObject
+(instancetype)shared;
- (void)updateSdkState;
- (NSString *)adConfigRequestUrlForEnvironment:(SUDAdBridgeEnvironment)environment isChina:(BOOL)isChina;
/// 请求广告配置，返回取消句柄（调用后终止本次请求）。
- (dispatch_block_t)requestAdConfig:(SUDMAdConfigReqModel *)reqModel
                                url:(NSString *)requestUrl
                            success:(void(^_Nullable)(SUDMAdConfigRespModel * _Nonnull resp))success
                            failure:(void(^_Nullable)(NSError * _Nullable error))failure;

/// 非公开调试开关：广告配置请求（requestAdConfig）是否明文（不加密）传输。默认 NO（加密）。
/// 必须在 SDK 初始化前设置；初始化后冻结，后续设置无效。Release 同样可用，不依赖 DEBUG。
/// 只影响广告配置初始化与刷新，不影响广告事件上报。
- (void)setAdConfigPlaintextEnabled:(BOOL)enabled;
/// 读取当前生效的广告配置明文开关（初始化后为冻结快照）
- (BOOL)isAdConfigPlaintextEnabled;
/// SDK 初始化时冻结开关快照（此后 setter 不再生效）
- (void)freezeAdConfigPlaintext;
/// SDK 反初始化时重置开关与冻结状态，允许下次初始化前重新设置
- (void)resetAdConfigPlaintext;

@end

NS_ASSUME_NONNULL_END
