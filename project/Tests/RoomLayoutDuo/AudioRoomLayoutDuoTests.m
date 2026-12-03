#import <XCTest/XCTest.h>
#import "AudioRoomLayoutHarness.h"

@interface AudioRoomLayoutDuoTests : XCTestCase
@property(nonatomic, strong) UIWindow *window;
@property(nonatomic, strong) UIWindow *previousWindow;
@end
@implementation AudioRoomLayoutDuoTests

- (NSArray<NSDictionary *> *)scenarios {
    return @[
        @{@"size": [NSValue valueWithCGSize:CGSizeMake(568, 320)], @"insets": [NSValue valueWithUIEdgeInsets:UIEdgeInsetsZero], @"rowHeight": @88, @"headWidth": @34},
        @{@"size": [NSValue valueWithCGSize:CGSizeMake(812, 375)], @"insets": [NSValue valueWithUIEdgeInsets:UIEdgeInsetsMake(0, 44, 21, 44)], @"rowHeight": @105, @"headWidth": @51},
        @{@"size": [NSValue valueWithCGSize:CGSizeMake(951, 669)], @"insets": [NSValue valueWithUIEdgeInsets:UIEdgeInsetsMake(0, 0, 34, 84)], @"rowHeight": @108, @"headWidth": @54},
        @{@"size": [NSValue valueWithCGSize:CGSizeMake(320, 568)], @"insets": [NSValue valueWithUIEdgeInsets:UIEdgeInsetsZero], @"rowHeight": @110, @"headWidth": @54},
        @{@"size": [NSValue valueWithCGSize:CGSizeMake(466, 678)], @"insets": [NSValue valueWithUIEdgeInsets:UIEdgeInsetsMake(0, 0, 34, 0)], @"rowHeight": @110, @"headWidth": @54}
    ];
}
- (void)closeRoom {
    self.window.hidden = YES;
    self.window.rootViewController = nil;
    self.window = nil;
    [self.previousWindow makeKeyAndVisible];
    self.previousWindow = nil;
}
- (void)tearDown {
    [self closeRoom];
    [super tearDown];
}
- (AudioRoomLayoutHarness *)newRoomInDirection:(UIUserInterfaceLayoutDirection)direction {
    [self closeRoom];
    UIWindowScene *scene;
    for (UIScene *candidate in UIApplication.sharedApplication.connectedScenes) {
        if ([candidate isKindOfClass:UIWindowScene.class] && candidate.activationState == UISceneActivationStateForegroundActive) {
            scene = (UIWindowScene *)candidate;
            break;
        }
    }
    XCTAssertNotNil(scene);
    for (UIWindow *window in scene.windows) {
        if (window.isKeyWindow) self.previousWindow = window;
    }
    self.window = [[UIWindow alloc] initWithWindowScene:scene];
    self.window.frame = CGRectMake(7, 11, 466, 678);
    AudioRoomLayoutHarness *room = [AudioRoomLayoutHarness new];
    room.view.frame = self.window.bounds;
    [room installAudioRoomViews];
    // Set application-owned views before attaching the room. Recursively forcing
    // already-laid-out UIStackView private subviews can corrupt its native engine.
    NSMutableArray<UIView *> *owned = [@[room.view, room.contentView, room.sceneView, room.naviView, room.audioMicContentView] mutableCopy];
    [owned addObject:[room.audioMicContentView valueForKey:@"containerView"]];
    [owned addObjectsFromArray:[room.audioMicContentView valueForKey:@"guestRows"]];
    for (AudioMicroView *seat in room.audioMicContentView.micArr) {
        [owned addObjectsFromArray:@[seat, (UIView *)seat.headerView, seat.nameLabel, seat.giftImageView]];
    }
    for (UIView *view in owned) {
        view.semanticContentAttribute = direction == UIUserInterfaceLayoutDirectionRightToLeft ? UISemanticContentAttributeForceRightToLeft : UISemanticContentAttributeForceLeftToRight;
    }
    [room dtLayoutViews];
    [room roomTypeReloadContent];
    self.window.rootViewController = room;
    [self.window makeKeyAndVisible];
    return room;
}
- (void)layoutRoom:(AudioRoomLayoutHarness *)room scenario:(NSDictionary *)scenario direction:(UIUserInterfaceLayoutDirection)direction {
    CGSize size = [scenario[@"size"] CGSizeValue];
    UIEdgeInsets desiredInsets = [scenario[@"insets"] UIEdgeInsetsValue];
    self.window.frame = (CGRect){CGPointMake(7, 11), size};
    room.view.frame = self.window.bounds;
    room.additionalSafeAreaInsets = UIEdgeInsetsZero;
    [self.window layoutIfNeeded];
    [room.view layoutIfNeeded];
    UIEdgeInsets hardwareInsets = room.view.safeAreaInsets;
    room.additionalSafeAreaInsets = UIEdgeInsetsMake(desiredInsets.top - hardwareInsets.top, desiredInsets.left - hardwareInsets.left, desiredInsets.bottom - hardwareInsets.bottom, desiredInsets.right - hardwareInsets.right);
    [self.window setNeedsLayout];
    [self.window layoutIfNeeded];
    [room.view setNeedsLayout];
    [room.view layoutIfNeeded];
    [room updateAudioMicLayoutForCurrentBounds];
    [room.view layoutIfNeeded];
    XCTAssertEqualWithAccuracy(self.window.bounds.size.width, size.width, 0.5);
    XCTAssertEqualWithAccuracy(self.window.bounds.size.height, size.height, 0.5);
    UIEdgeInsets actual = room.sceneView.safeAreaInsets;
    XCTAssertEqualWithAccuracy(actual.top, desiredInsets.top, 0.5, @"%@", scenario);
    XCTAssertEqualWithAccuracy(actual.left, desiredInsets.left, 0.5, @"%@", scenario);
    XCTAssertEqualWithAccuracy(actual.bottom, desiredInsets.bottom, 0.5, @"%@", scenario);
    XCTAssertEqualWithAccuracy(actual.right, desiredInsets.right, 0.5, @"%@", scenario);
    XCTAssertEqual(room.audioMicContentView.effectiveUserInterfaceLayoutDirection, direction);
}
- (void)assertRootRegions:(AudioRoomLayoutHarness *)room scenario:(NSDictionary *)scenario {
    BOOL landscape = [scenario[@"size"] CGSizeValue].width > [scenario[@"size"] CGSizeValue].height;
    CGRect safe = room.sceneView.safeAreaLayoutGuide.layoutFrame;
    CGRect microphones = room.audioMicContentView.frame;
    XCTAssertEqualWithAccuracy(CGRectGetMinX(microphones), CGRectGetMinX(safe), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMaxX(microphones), CGRectGetMaxX(safe), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMinY(microphones), CGRectGetMaxY(room.naviView.frame) + (landscape ? 16 : 20), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetHeight(microphones), landscape ? 2 * [scenario[@"rowHeight"] doubleValue] : 350, 0.5);
    CGRect messages = room.msgBgView.frame;
    CGRect controls = room.operatorView.frame;
    XCTAssertEqualWithAccuracy(CGRectGetMinX(messages), CGRectGetMinX(safe), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMaxX(messages), CGRectGetMaxX(safe), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMinY(messages), CGRectGetMaxY(microphones), 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMaxY(messages), CGRectGetMinY(controls) - (landscape ? 4 : 20), 0.5);
    XCTAssertGreaterThanOrEqual(messages.size.height, 19.5);
    XCTAssertEqualWithAccuracy(controls.size.height, 44, 0.5);
    XCTAssertEqualWithAccuracy(CGRectGetMaxY(controls), CGRectGetMaxY(safe), 0.5);
}
- (NSArray<NSValue *> *)visiblePartsOfSeat:(AudioMicroView *)seat inRoom:(AudioRoomLayoutHarness *)room {
    UIView *header = (UIView *)seat.headerView;
    return @[[NSValue valueWithCGRect:[header convertRect:header.bounds toView:room.sceneView]],
             [NSValue valueWithCGRect:[seat.nameLabel convertRect:seat.nameLabel.bounds toView:room.sceneView]],
             [NSValue valueWithCGRect:[seat.giftImageView convertRect:seat.giftImageView.bounds toView:room.sceneView]]];
}
- (void)assertSeatsVisibleAndSeparate:(AudioRoomLayoutHarness *)room scenario:(NSDictionary *)scenario {
    NSArray<AudioMicroView *> *seats = room.audioMicContentView.micArr;
    XCTAssertEqual(seats.count, 9);
    CGRect safe = room.sceneView.safeAreaLayoutGuide.layoutFrame;
    NSMutableArray<NSArray<NSValue *> *> *parts = NSMutableArray.new;
    for (NSUInteger seatIndex = 0; seatIndex < seats.count; seatIndex++) {
        AudioMicroView *seat = seats[seatIndex];
        NSArray<NSValue *> *seatParts = [self visiblePartsOfSeat:seat inRoom:room];
        CGFloat expectedHead = seatIndex == 0 ? 72 : [scenario[@"headWidth"] doubleValue];
        XCTAssertEqualWithAccuracy(seatParts[0].CGRectValue.size.width, expectedHead, 0.5);
        XCTAssertEqualWithAccuracy(seatParts[0].CGRectValue.size.height, expectedHead, 0.5);
        XCTAssertEqualWithAccuracy(seatParts[1].CGRectValue.size.width, 70, 0.5);
        XCTAssertEqualWithAccuracy(seatParts[1].CGRectValue.size.height, seatIndex == 0 ? 34 : 30, 0.5);
        XCTAssertEqualWithAccuracy(seatParts[2].CGRectValue.size.width, 32, 0.5);
        XCTAssertEqualWithAccuracy(seatParts[2].CGRectValue.size.height, 32, 0.5);
        for (NSValue *part in seatParts) {
            XCTAssertTrue(CGRectContainsRect(CGRectInset(safe, -0.5, -0.5), part.CGRectValue), @"Seat %lu outside safe frame %@: %@ (%@)", (unsigned long)seatIndex, NSStringFromCGRect(safe), part, scenario);
            XCTAssertGreaterThanOrEqual(CGRectGetMinY(part.CGRectValue), CGRectGetMaxY(room.naviView.frame) - 0.5);
            XCTAssertLessThanOrEqual(CGRectGetMaxY(part.CGRectValue), CGRectGetMinY(room.msgBgView.frame) + 0.5);
        }
        [parts addObject:seatParts];
    }
    // Avatar and gift overlap within one seat by design. Compare every component
    // against every component of other seats, rather than intersecting union boxes.
    for (NSUInteger first = 0; first < parts.count; first++) {
        for (NSUInteger second = first + 1; second < parts.count; second++) {
            for (NSUInteger firstPart = 0; firstPart < 3; firstPart++) {
                for (NSUInteger secondPart = 0; secondPart < 3; secondPart++) {
                    CGRect intersection = CGRectIntersection(parts[first][firstPart].CGRectValue, parts[second][secondPart].CGRectValue);
                    XCTAssertTrue(CGRectIsNull(intersection) || intersection.size.width <= 0.5 || intersection.size.height <= 0.5,
                                  @"Seats %lu/%lu parts %lu/%lu overlap %@ (%@)", (unsigned long)first, (unsigned long)second, (unsigned long)firstPart, (unsigned long)secondPart, NSStringFromCGRect(intersection), scenario);
                }
            }
        }
    }
}
- (void)testProductionAudioSeatsFitEveryRequestedSizeInLTR {
    AudioRoomLayoutHarness *room = [self newRoomInDirection:UIUserInterfaceLayoutDirectionLeftToRight];
    for (NSDictionary *scenario in self.scenarios) {
        [self layoutRoom:room scenario:scenario direction:UIUserInterfaceLayoutDirectionLeftToRight];
        [self assertRootRegions:room scenario:scenario];
        [self assertSeatsVisibleAndSeparate:room scenario:scenario];
    }
}
- (void)testProductionAudioSeatsFitEveryRequestedSizeInRTL {
    AudioRoomLayoutHarness *room = [self newRoomInDirection:UIUserInterfaceLayoutDirectionRightToLeft];
    for (NSDictionary *scenario in self.scenarios) {
        [self layoutRoom:room scenario:scenario direction:UIUserInterfaceLayoutDirectionRightToLeft];
        [self assertRootRegions:room scenario:scenario];
        [self assertSeatsVisibleAndSeparate:room scenario:scenario];
    }
}
- (void)testProductionOwnerAndGuestsMirrorInRTL {
    for (NSDictionary *scenario in self.scenarios) {
        AudioRoomLayoutHarness *room = [self newRoomInDirection:UIUserInterfaceLayoutDirectionLeftToRight];
        [self layoutRoom:room scenario:scenario direction:UIUserInterfaceLayoutDirectionLeftToRight];
        CGRect ownerLTR = room.audioMicContentView.micArr[0].frame;
        CGRect firstLTR = [room.audioMicContentView.micArr[1] convertRect:room.audioMicContentView.micArr[1].bounds toView:room.audioMicContentView];
        CGRect safeLTR = room.sceneView.safeAreaLayoutGuide.layoutFrame;
        room = [self newRoomInDirection:UIUserInterfaceLayoutDirectionRightToLeft];
        [self layoutRoom:room scenario:scenario direction:UIUserInterfaceLayoutDirectionRightToLeft];
        CGRect ownerRTL = room.audioMicContentView.micArr[0].frame;
        CGRect firstRTL = [room.audioMicContentView.micArr[1] convertRect:room.audioMicContentView.micArr[1].bounds toView:room.audioMicContentView];
        CGFloat width = room.audioMicContentView.bounds.size.width;
        XCTAssertTrue(CGRectEqualToRect(safeLTR, room.sceneView.safeAreaLayoutGuide.layoutFrame));
        XCTAssertEqualWithAccuracy(CGRectGetMinX(ownerRTL), width - CGRectGetMaxX(ownerLTR), 0.5);
        XCTAssertEqualWithAccuracy(CGRectGetMinX(firstRTL), width - CGRectGetMaxX(firstLTR), 0.5);
        XCTAssertEqualWithAccuracy(CGRectGetMinY(ownerRTL), CGRectGetMinY(ownerLTR), 0.5);
        XCTAssertEqualWithAccuracy(CGRectGetMinY(firstRTL), CGRectGetMinY(firstLTR), 0.5);
    }
}
- (void)testRotationKeepsSeatObjectsModelsStateAndCallbacks {
    for (NSNumber *rtl in @[@NO, @YES]) {
        UIUserInterfaceLayoutDirection direction = rtl.boolValue ? UIUserInterfaceLayoutDirectionRightToLeft : UIUserInterfaceLayoutDirectionLeftToRight;
        AudioRoomLayoutHarness *room = [self newRoomInDirection:direction];
        NSArray<AudioMicroView *> *seats = room.audioMicContentView.micArr.copy;
        NSMutableArray *models = NSMutableArray.new;
        NSMutableArray *tokens = NSMutableArray.new;
        for (AudioMicroView *seat in seats) {
            [models addObject:seat.model];
            [tokens addObject:seat.model.stateToken];
            XCTAssertNotNil(seat.onTapCallback);
        }
        __block AudioRoomMicModel *tappedModel;
        room.audioMicContentView.onTapCallback = ^(AudioRoomMicModel *model) { tappedModel = model; };
        for (NSDictionary *scenario in self.scenarios) {
            [self layoutRoom:room scenario:scenario direction:direction];
            XCTAssertEqual(room.audioMicContentView.micArr.count, 9);
            for (NSUInteger index = 0; index < seats.count; index++) {
                AudioMicroView *seat = room.audioMicContentView.micArr[index];
                XCTAssertEqual(seat, seats[index]);
                XCTAssertEqual(seat.model, models[index]);
                XCTAssertEqual(seat.model.stateToken, tokens[index]);
                seat.onTapCallback(seat.model);
                XCTAssertEqual(tappedModel, models[index]);
            }
        }
    }
}
@end
