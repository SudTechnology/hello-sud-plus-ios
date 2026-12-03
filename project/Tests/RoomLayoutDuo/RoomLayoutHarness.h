#import <UIKit/UIKit.h>
@interface RoomLayoutHarness : UIViewController
- (void)installRoomViews;
- (void)dtLayoutViews;
- (void)changeScaleSmallMic:(BOOL)small;
@property(nonatomic, strong, readonly) UIView *contentView;
@property(nonatomic, strong, readonly) UIView *naviView;
@property(nonatomic, strong, readonly) UIView *gameMicContentView;
@end
