#import "RoomLayoutHarness.h"
@class AudioRoomMicModel, SudFSMMGDecorator, SDAnimatedImageView;
#import "AudioMicContentView.h"

@interface AudioRoomMicModel : NSObject
@property(nonatomic, assign) NSInteger micIndex;
@property(nonatomic, strong) NSObject *stateToken;
@end

@interface AudioMicroView (AudioRoomLayoutInspection)
@property(nonatomic, strong, readonly) UIView *nameLabel;
@property(nonatomic, strong, readonly) UIView *giftImageView;
@end

@interface RoomLayoutHarness (AudioLayoutInspection)
@property(nonatomic, strong, readonly) UIView *sceneView;
@property(nonatomic, strong, readonly) UIView *operatorView;
@property(nonatomic, strong, readonly) UIView *msgBgView;
@property(nonatomic, strong, readonly) UIView *gameView;
@property(nonatomic, strong, readonly) UIView *gameNumLabel;
@property(nonatomic, strong, readonly) UIView *gameTopShadeNode;
@end

@interface AudioRoomLayoutHarness : RoomLayoutHarness
@property(nonatomic, strong) AudioMicContentView *audioMicContentView;
- (void)installAudioRoomViews;
- (void)roomTypeReloadContent;
- (void)updateAudioMicLayoutForCurrentBounds;
@end
