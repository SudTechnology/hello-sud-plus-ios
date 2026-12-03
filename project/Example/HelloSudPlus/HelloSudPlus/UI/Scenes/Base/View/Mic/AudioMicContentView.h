//
//  AudioMicContentView.h
//  HelloSud-iOS
//
//  Created by Mary on 2022/1/21.
//

#import "BaseView.h"
#import "AudioMicroView.h"

NS_ASSUME_NONNULL_BEGIN
/// 语音房麦位视图
@interface AudioMicContentView : BaseView

@property (nonatomic, weak) SudFSMMGDecorator *ISUDFSMMG;

typedef void(^OnUpdateMicArrCallBack)(NSArray <AudioMicroView *> *micArr);
@property (nonatomic, copy) OnUpdateMicArrCallBack updateMicArrCallBack;
@property (nonatomic, copy) NSMutableArray <AudioMicroView *> *micArr;

/// 点击麦位回调
@property (nonatomic, copy)TapMicViewBlock onTapCallback;

/// 根据当前窗口尺寸和安全区更新麦位布局，保留已有麦位及状态。
- (void)updateLayoutForContainerSize:(CGSize)size safeAreaInsets:(UIEdgeInsets)insets;
@end

NS_ASSUME_NONNULL_END
