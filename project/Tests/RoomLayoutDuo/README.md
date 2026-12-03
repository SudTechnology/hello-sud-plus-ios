# Room layout Duo regression

Run on an explicitly selected simulator:

```sh
SUD_RUBY=ruby project/Tests/RoomLayoutDuo/run-tests.sh /path/to/ios-hello-sud-plus SIMULATOR_UDID
```

Requires installed Demo Pods (Masonry), current Xcode and Ruby with the `xcodeproj` gem. All generated source, projects, DerivedData and results go under a temporary directory. Set `SUD_ROOM_LAYOUT_TEST_WORK_ROOT` to reuse a cache. The runner restores the original simulator power state if it starts the device.

The generator extracts `dtLayoutViews` and `changeScaleSmallMic:` verbatim from the current `BaseSceneViewController.m` on every run. The generated harness compiles and executes those production method bodies with the installed Masonry implementation and the actual `DTUIView+Extension.m` directional safe-area helpers; the test does not reproduce their constraints. Its custom views are plain `UIView` replacements with no-op rendering methods, so it does not initialize a game SDK, network or room service. `#line` keeps compiler diagnostics tied to the production source.

Six base-room tests cover installing the actual room constraints, switching both microphone layout states, keeping navigation inside its safe area across folded/unfolded/landscape dimensions, and real LTR/RTL geometry. They keep physical safe-area insets asymmetric, assert that the 8pt/16pt navigation margins exchange sides in RTL, and verify that the compact 115pt microphone area moves from physical right to physical left while its expanded state continues to fill the safe area. They also validate the real helper attributes, rather than replacing those getters in the harness. This caught the `NSInvalidArgumentException` caused by connecting Masonry `leading/trailing` attributes to `safeAreaLayoutGuideLeft/Right`. Geometry changes are UIKit view fixtures, not a physical fold event or a full App integration test.

Executed on the iOS 27.2 Duo simulator. The host deploys to iOS 15; the XCTest bundle requires iOS 17 to match current XCTest. This does not validate an iOS 15 runtime.

Four audio-room regressions execute the complete current `AudioMicContentView` implementation, the actual `AudioMicroView` view creation and layout methods, and `AudioRoomViewController`'s `dtLayoutViews`, `viewDidLayoutSubviews`, `updateAudioMicLayoutForCurrentBounds` and `roomTypeReloadContent`. They compile the real `BaseView` lifecycle. Only service data and custom drawing are replaced: nine fixed microphone models are provided locally and the name label reserves a 70×30pt guest or 70×34pt owner footprint, accounting for production 6pt line spacing and the owner's 12pt attachment. No RTC, SDK, backend, language or environment setting is changed.

The audio tests cover 568×320 with zero safe-area insets; 812×375 with physical left/right 44pt and bottom 21pt; Duo 951×669 with right 84pt and bottom 34pt; 320×568; and 466×678 with bottom 34pt. They assert that each fixture's effective native safe-area insets match its target exactly, compensating for the simulator host's hardware insets. Every size runs in LTR and RTL. Each room receives its direction before window attachment; mirror comparisons use separate rooms so the fixture never forces direction onto UIKit stack-view internals. Checks compare avatar, name and overflowing 32×32pt gift rectangles individually across all seats, verify mirrored seat positions and at least 20pt of message space plus the 44pt control area, and preserve the original nine view/model/state objects and tap callbacks during in-place resizing. Both portrait-to-landscape transitions and landscape row-height changes are included.

The runner records simulator power state before and after each run in `devices-before.json` and `devices-after.json` under its temporary run directory. These are UIKit geometry regressions, not a physical fold event or a live room integration test.

The full-height name fixtures catch cross-seat name/gift intersections in the previously captured layout. Nickname/gift overlap checks keep the full 30pt/34pt height even in the shortest landscape viewport, including between the owner’s gift and the first guest’s name.
