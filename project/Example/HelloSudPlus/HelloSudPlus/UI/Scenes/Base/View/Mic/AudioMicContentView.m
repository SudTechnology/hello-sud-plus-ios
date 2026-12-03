//
//  AudioMicContentView.m
//  HelloSud-iOS
//
//  Created by Mary on 2022/1/21.
//

#import "AudioMicContentView.h"
#import "AudioMicroView.h"

@interface AudioMicContentView ()
@property (nonatomic, strong) AudioMicroView *ownerMicView;
@property (nonatomic, strong) UIStackView *containerView;
@property (nonatomic, strong) NSArray<UIStackView *> *guestRows;
@property (nonatomic, assign) BOOL hasAppliedLayout;
@property (nonatomic, assign) BOOL landscapeLayout;
@property (nonatomic, assign) CGFloat micRowHeight;

@end

@implementation AudioMicContentView

- (void)dtConfigUI {
    WeakSelf
    [self.micArr removeAllObjects];
    for (UIView *view in self.containerView.arrangedSubviews.copy) {
        [self.containerView removeArrangedSubview:view];
        [view removeFromSuperview];
    }
    NSMutableArray<UIStackView *> *rows = NSMutableArray.new;
    for (NSInteger rowIndex = 0; rowIndex < 2; rowIndex++) {
        UIStackView *row = [[UIStackView alloc] init];
        row.axis = UILayoutConstraintAxisHorizontal;
        row.distribution = UIStackViewDistributionEqualSpacing;
        row.alignment = UIStackViewAlignmentTop;
        [self.containerView addArrangedSubview:row];
        [rows addObject:row];
    }
    self.guestRows = rows;
    self.ownerMicView.micType = HSAudioMic;
    self.ownerMicView.ISUDFSMMG = self.ISUDFSMMG;
    self.ownerMicView.onTapCallback = ^(AudioRoomMicModel * _Nonnull micModel) {
        if (weakSelf.onTapCallback) weakSelf.onTapCallback(micModel);
    };
    self.ownerMicView.model = kAudioRoomService.currentRoomVC.dicMicModel[@"0"];
    [self.micArr addObject:self.ownerMicView];
    for (int i = 1; i < 9; i++) {
        AudioMicroView *micNode = [[AudioMicroView alloc] init];
        micNode.headWidth = 54;
        micNode.micType = HSAudioMic;
        micNode.ISUDFSMMG = self.ISUDFSMMG;
        micNode.onTapCallback = ^(AudioRoomMicModel * _Nonnull micModel) {
            if (weakSelf.onTapCallback) weakSelf.onTapCallback(micModel);
        };
        NSString *key = [NSString stringWithFormat:@"%@", @(i)];
        micNode.model = kAudioRoomService.currentRoomVC.dicMicModel[key];
        [self.guestRows[(i - 1) / 4] addArrangedSubview:micNode];
        [self.micArr addObject:micNode];
    }
    self.hasAppliedLayout = NO;
    [self updateLayoutForContainerSize:CGSizeZero safeAreaInsets:UIEdgeInsetsZero];
    if (self.updateMicArrCallBack) {
        self.updateMicArrCallBack(self.micArr);
    }
}

- (void)dtAddViews {
    [self addSubview:self.ownerMicView];
    [self addSubview:self.containerView];
}

- (void)dtLayoutViews {
    [self updateLayoutForContainerSize:CGSizeZero safeAreaInsets:UIEdgeInsetsZero];
}

- (void)updateLayoutForContainerSize:(CGSize)size safeAreaInsets:(UIEdgeInsets)insets {
    BOOL landscape = size.width > size.height;
    // 横屏预留 144pt：导航 60 + 麦区间距 16 + 操作栏 44 + 消息间距 4 + 最小聊天区 20。
    CGFloat rowHeight = landscape ? floor(MIN(108, MAX(88, (size.height - insets.top - insets.bottom - 144) / 2))) : 110;
    if (self.hasAppliedLayout && self.landscapeLayout == landscape && self.micRowHeight == rowHeight) {
        return;
    }
    self.hasAppliedLayout = YES;
    self.landscapeLayout = landscape;
    self.micRowHeight = rowHeight;

    self.ownerMicView.headWidth = 72;
    self.ownerMicView.headerView.layer.cornerRadius = 36;
    [self.ownerMicView mas_remakeConstraints:^(MASConstraintMaker *make) {
        // 竖屏 130pt 容纳头像 72 + 间距 8 + 双行昵称 34 + 礼物上溢 14 + 间隙 2。
        make.size.mas_equalTo(CGSizeMake(72, landscape ? 118 : 130));
        if (landscape) {
            make.leading.equalTo(self).offset(22);
            make.centerY.equalTo(self);
        } else {
            make.top.equalTo(self);
            make.centerX.equalTo(self);
        }
    }];
    [self.containerView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.trailing.equalTo(self).offset(-22);
        make.bottom.equalTo(self);
        if (landscape) {
            // 最小头像时昵称向外延伸 18pt，加房主礼物外溢 14pt，保留 2pt 间隙。
            make.leading.equalTo(self.ownerMicView.mas_trailing).offset(34);
            make.top.equalTo(self);
        } else {
            make.leading.equalTo(self).offset(22);
            make.top.equalTo(self.ownerMicView.mas_bottom);
        }
    }];
    // 横屏昵称两行含行距约 30pt，另预留上下间距与下一行礼物上溢，共 54pt。
    CGFloat headWidth = landscape ? rowHeight - 54 : 54;
    for (UIStackView *row in self.guestRows) {
        [row mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(rowHeight);
        }];
        for (AudioMicroView *mic in row.arrangedSubviews) {
            mic.headWidth = headWidth;
            mic.headerView.layer.cornerRadius = headWidth / 2;
            [mic mas_updateConstraints:^(MASConstraintMaker *make) {
                make.width.mas_equalTo(headWidth);
                make.height.mas_equalTo(rowHeight);
            }];
        }
    }
    [self setNeedsLayout];
}

- (AudioMicroView *)ownerMicView {
    if (!_ownerMicView) {
        _ownerMicView = [[AudioMicroView alloc] init];
    }
    return _ownerMicView;
}

- (UIStackView *)containerView {
    if (!_containerView) {
        _containerView = [[UIStackView alloc] init];
        _containerView.axis = UILayoutConstraintAxisVertical;
        _containerView.distribution = UIStackViewDistributionFill;
        _containerView.alignment = UIStackViewAlignmentFill;
        _containerView.spacing = 0;
    }
    return _containerView;
}

- (NSMutableArray *)micArr {
    if (_micArr == nil) {
        _micArr = NSMutableArray.new;
    }
    return _micArr;
}

- (void)setISUDFSMMG:(SudFSMMGDecorator *)ISUDFSMMG {
    _ISUDFSMMG = ISUDFSMMG;
    for (AudioMicroView *v in self.micArr) {
        v.ISUDFSMMG = ISUDFSMMG;
    }
}

@end
