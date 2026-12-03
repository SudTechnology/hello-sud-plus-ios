#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, SUDOPShareErrorCode) {
    kSUDOPShareErrorNotSupported = -10500,
    kSUDOPShareErrorInvalidParams = -10501,
    kSUDOPShareErrorBusy = -10502,
    kSUDOPShareErrorTimeout = -10504,
    kSUDOPShareErrorHost = -10505,
};

/** SDK 使用当前游戏加载信息构造分享内容；实际分享由宿主完成。 */
@interface SUDOPShareAppMessageOptions : NSObject
@property(nonatomic, copy) NSString *gameId;
@property(nonatomic, copy) NSString *title;
@property(nonatomic, copy) NSString *imageUrl;
@property(nonatomic, copy) NSString *query;
@end

NS_ASSUME_NONNULL_END
