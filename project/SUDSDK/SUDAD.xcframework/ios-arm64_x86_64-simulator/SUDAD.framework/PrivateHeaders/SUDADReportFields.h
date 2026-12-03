#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

// SUDAD 埋点协议字段集中维护；常量仅供 SDK 内部使用，不改变线上字段名或类型。
// 通用 app_id、game_id、user_id、device_info、ctime、utime、request_id 等
// 继续由 SUDReportEvent / SUDReportManager 生成；此处不重复实现通用上下文和传输协议。

// 事件名：业务侧传后缀，Reporter 统一补 sud_ad_ 前缀。
static NSString *const kSUDADReportEventPrefix = @"sud_ad_";
static NSString *const kSUDADReportEventInitStart = @"init_start";
static NSString *const kSUDADReportEventInitEnd = @"init_end";
static NSString *const kSUDADReportEventInitFailed = @"init_failed";
static NSString *const kSUDADReportEventRequestStart = @"request_start";
static NSString *const kSUDADReportEventRequestEnd = @"request_end";
static NSString *const kSUDADReportEventRequestFailed = @"request_failed";
static NSString *const kSUDADReportEventFillEnd = @"fill_end";
static NSString *const kSUDADReportEventFillFailed = @"fill_failed";
static NSString *const kSUDADReportEventDownloadEnd = @"download_end";
static NSString *const kSUDADReportEventDownloadFailed = @"download_failed";
static NSString *const kSUDADReportEventBiddingWin = @"bidding_win";
static NSString *const kSUDADReportEventBiddingLoss = @"bidding_loss";
static NSString *const kSUDADReportEventShowIsReady = @"show_is_ready";
static NSString *const kSUDADReportEventShowStart = @"show_start";
static NSString *const kSUDADReportEventShowEnd = @"show_end";
static NSString *const kSUDADReportEventShowFailed = @"show_failed";
static NSString *const kSUDADReportEventPlayStart = @"play_start";
static NSString *const kSUDADReportEventPlayEnd = @"play_end";
static NSString *const kSUDADReportEventPlayFailed = @"play_failed";
static NSString *const kSUDADReportEventClickStart = @"click_start";
static NSString *const kSUDADReportEventClickEnd = @"click_end";
static NSString *const kSUDADReportEventClickFailed = @"click_failed";
static NSString *const kSUDADReportEventReward = @"reward";
static NSString *const kSUDADReportEventClose = @"close";

// 事件顶层字段：上报 JSON 的实际键名。
/// NSString，完整事件名
static NSString *const kSUDADReportFieldEvent = @"event";
/// NSNumber，SUDAD = 5
static NSString *const kSUDADReportFieldEventSource = @"event_source";
/// NSNumber，事件分类
static NSString *const kSUDADReportFieldEventType = @"event_type";
/// NSString
static NSString *const kSUDADReportFieldAdnSdkVersion = @"adn_sdk_version";
/// NSString
static NSString *const kSUDADReportFieldBundleKey = @"bundle_key";
static NSString *const kSUDADReportFieldJoinId = @"join_id";
/// NSString，可选
static NSString *const kSUDADReportFieldLastJoinId = @"last_join_id";
/// NSDictionary
static NSString *const kSUDADReportFieldAdInfo = @"ad_info";
/// NSDictionary，事件附加字段
static NSString *const kSUDADReportFieldExtra = @"extra";
/// NSDictionary，失败时填写
static NSString *const kSUDADReportFieldErrorInfo = @"error_info";

// ad_info：标识按当前协议转为整数；素材 ID 和价格的转换仍由 Reporter 负责。
/// NSNumber，正整数
static NSString *const kSUDADReportFieldAdnAppId = @"adn_app_id";
/// NSNumber，正整数
static NSString *const kSUDADReportFieldAdnPlacementId = @"adn_placement_id";
/// NSNumber，整数
static NSString *const kSUDADReportFieldSubjectId = @"subject_id";
/// NSNumber，正整数
static NSString *const kSUDADReportFieldGameAdUnitId = @"game_ad_unit_id";
/// NSNumber，毫秒
static NSString *const kSUDADReportFieldAdnMaterialDuration = @"adn_material_duration";
/// NSString
static NSString *const kSUDADReportFieldAdnDspPlacementId = @"adn_dsp_placement_id";
/// NSNumber，激励视频 = 2
static NSString *const kSUDADReportFieldAdnDspAdType = @"adn_dsp_ad_type";
/// NSNumber，激励视频 = 2
static NSString *const kSUDADReportFieldAdnAdType = @"adn_ad_type";
/// NSNumber
static NSString *const kSUDADReportFieldBiddingType = @"bidding_type";
/// NSNumber，floorPriceMicros / 10000
static NSString *const kSUDADReportFieldAdnCallerFloorPrice = @"adn_caller_floor_price";
/// NSString，保持出价侧标识的前导零。
static NSString *const kSUDADReportFieldDspId = @"dsp_id";
/// NSString，JSON 字符串
static NSString *const kSUDADReportFieldAdnDspParam = @"adn_dsp_param";
/// 小游戏直跳没有外链，四种链接按字段字典填空字符串。
static NSString *const kSUDADReportFieldAdnAppLink = @"adn_app_link";
static NSString *const kSUDADReportFieldAdnDeepLink = @"adn_deep_link";
static NSString *const kSUDADReportFieldAdnUniversalLink = @"adn_universal_link";
static NSString *const kSUDADReportFieldAdnH5Url = @"adn_h5_url";
/// NSString
static NSString *const kSUDADReportFieldAdnMaterialMainTitle = @"adn_material_main_title";
/// NSString
static NSString *const kSUDADReportFieldAdnMaterialSubTitle = @"adn_material_sub_title";
/// NSString
static NSString *const kSUDADReportFieldAdnCtaCopywriting = @"adn_cta_copywriting";
/// NSNumber，仅上报可表示为正整数的游戏 ID
static NSString *const kSUDADReportFieldAdnTargetGameId = @"adn_target_game_id";
/// NSNumber，小游戏 = 1
static NSString *const kSUDADReportFieldAdnJumpType = @"adn_jump_type";
/// NSNumber，当前模板 = 1
static NSString *const kSUDADReportFieldAdnMaterialTemplateId = @"adn_material_template_id";
/// NSString
static NSString *const kSUDADReportFieldAdnMaterialVideoUrl = @"adn_material_video_url";
/// NSString
static NSString *const kSUDADReportFieldAdnMaterialImageUrl = @"adn_material_image_url";
/// NSNumber，ecpmMicros / 10000
static NSString *const kSUDADReportFieldAdnCallerPrice = @"adn_caller_price";
/// NSNumber，winner / 10000
static NSString *const kSUDADReportFieldAdnDealPrice = @"adn_deal_price";

// error_info：错误码保持字符串类型，与 extra.code 不同。
/// NSString
static NSString *const kSUDADReportFieldMsdkErrCode = @"msdk_err_code";
/// NSString
static NSString *const kSUDADReportFieldMsdkErrMessage = @"msdk_err_message";

// extra：由对应生命周期填写；时长统一为毫秒。
/// NSNumber，请求或下载耗时，毫秒
static NSString *const kSUDADReportFieldDuration = @"duration";
/// NSNumber，错误码
static NSString *const kSUDADReportFieldCode = @"code";
/// NSString，错误描述
static NSString *const kSUDADReportFieldMsg = @"msg";
/// NSString，下载素材地址
static NSString *const kSUDADReportFieldUrl = @"url";
/// NSNumber，沿用素材缓存类型
static NSString *const kSUDADReportFieldCacheType = @"cache_type";
/// NSNumber，命中缓存 = 1，未命中 = 2
static NSString *const kSUDADReportFieldHintCache = @"hint_cache";
/// NSString，true / false，不是 JSON 布尔值
static NSString *const kSUDADReportFieldResult = @"result";
/// NSNumber，视频时长，毫秒
static NSString *const kSUDADReportFieldVideoDuration = @"video_duration";
/// NSNumber，未获奖励关闭 = 1，已获奖励关闭 = 2
static NSString *const kSUDADReportFieldCloseType = @"close_type";

// 内部上下文字段：用于初始化、加载、展示之间传递，不直接作为 JSON 键上报。
/// NSString
static NSString *const kSUDADReportContextAppId = @"appId";
/// NSString
static NSString *const kSUDADReportContextPlacementId = @"placementId";
/// NSString
static NSString *const kSUDADReportContextJoinId = @"joinId";
/// NSString
static NSString *const kSUDADReportContextLastJoinId = @"lastJoinId";
/// NSNumber
static NSString *const kSUDADReportContextSubjectId = @"subjectId";
/// NSString
static NSString *const kSUDADReportContextGameAdUnitId = @"gameAdUnitId";
/// NSNumber
static NSString *const kSUDADReportContextBiddingType = @"biddingType";
/// NSNumber，原始 micros
static NSString *const kSUDADReportContextFloorPriceMicros = @"floorPriceMicros";
/// NSNumber，毫秒
static NSString *const kSUDADReportContextMaterialDurationMs = @"materialDurationMs";
/// NSDictionary，加载时固定的通用上下文快照
static NSString *const kSUDADReportContextSnapshot = @"reportSnapshot";

// SUDAD 业务上报请求头：值均为 NSString，不包含通用传输层生成的签名等字段。
static NSString *const kSUDADReportHeaderAppId = @"sud-sdk-app-id";
static NSString *const kSUDADReportHeaderBundleId = @"sud-sdk-bundle-id";
static NSString *const kSUDADReportHeaderUserId = @"sud-sdk-user-id";
static NSString *const kSUDADReportHeaderDeviceId = @"sud-sdk-device-id";
static NSString *const kSUDADReportHeaderVersion = @"sud-sdk-version";
static NSString *const kSUDADReportHeaderVersionAlias = @"sud-sdk-version-alias";
static NSString *const kSUDADReportHeaderPlatform = @"sud-sdk-platform";
static NSString *const kSUDADReportHeaderOsVersion = @"sud-os-version";
static NSString *const kSUDADReportHeaderDeviceBrand = @"sud-device-brand";

NS_ASSUME_NONNULL_END
