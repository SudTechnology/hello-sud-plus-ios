//
//  SUDAdBridgeDefines.h
//  SUDCoreKit
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^SUDAdBridgeCompletion)(NSDictionary * _Nullable response);
typedef void(^SUDAdBridgeEventHandler)(NSString *event, NSDictionary * _Nullable data);

/// 广告运行环境（桥接层中立定义，由产品侧下发；广告侧不感知具体产品的环境枚举）
typedef NS_ENUM(NSInteger, SUDAdBridgeEnvironment) {
    /// 未指定，按线上处理
    SUDAdBridgeEnvironmentUnknown = 0,
    /// 线上环境
    SUDAdBridgeEnvironmentProduction = 1,
    /// 测试环境
    SUDAdBridgeEnvironmentTest = 2,
};

FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestAdIdKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestAdTypeKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestAdUnitIdKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestSudAdUnitIdKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestGameIdKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestStyleKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestEnableAdDebuggerKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestEnableFakeAdsKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestViewControllerKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeRequestCustomRewardStringKey;

FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseSuccessKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseErrorCodeKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseErrorMessageKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseAdViewKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseRewardEndedKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseWidthKey;
FOUNDATION_EXPORT NSString * const SUDAdBridgeResponseHeightKey;

FOUNDATION_EXPORT NSString * const SUDAdBridgeAdTypeBanner;
FOUNDATION_EXPORT NSString * const SUDAdBridgeAdTypeSplash;
FOUNDATION_EXPORT NSString * const SUDAdBridgeAdTypeInterstitial;
FOUNDATION_EXPORT NSString * const SUDAdBridgeAdTypeRewardVideo;
FOUNDATION_EXPORT NSString * const SUDAdBridgeAdTypeCustom;

FOUNDATION_EXPORT NSString *const kSUDAdBridgeEventRequestOpenGame;
FOUNDATION_EXPORT NSString * const SUDAdBridgeEventDidLoad;
FOUNDATION_EXPORT NSString * const SUDAdBridgeEventDidShow;
FOUNDATION_EXPORT NSString * const SUDAdBridgeEventDidClick;
FOUNDATION_EXPORT NSString * const SUDAdBridgeEventDidClose;
FOUNDATION_EXPORT NSString * const SUDAdBridgeEventDidResize;
FOUNDATION_EXPORT NSString * const SUDAdBridgeEventError;

FOUNDATION_EXPORT NSString * const SUDAdBridgeErrorDomain;

NS_ASSUME_NONNULL_END
