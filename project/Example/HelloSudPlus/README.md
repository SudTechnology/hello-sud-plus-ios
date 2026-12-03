# HelloSudPlus 场景 demo

## Duo 窗口适配

- 使用单窗口 Scene 创建原生窗口，继续保留现有 `AppDelegate.window` 访问方式及前后台处理。
- 登录表单支持滚动；首页、游戏页和房间列表按当前容器宽度布局，窗口尺寸变化时重新排版。
- 顶部入口、麦位、房间操作区和键盘输入使用当前窗口/视图的安全区；横向约束使用配对的 `leading/trailing` 安全区属性，支持阿拉伯语 RTL 镜像并避免混用属性导致的房间崩溃。
- 游戏视图回调按容器所在屏幕的 `scale` 换算渲染像素，保留四边安全区；共享配置默认 `autoScale = 1`，支持显式覆盖。

## SDK 与运行要求

`project/SUDSDK` 中的 SUDCoreKit、SUDGI、SUDM（含配套广告库/适配器）和 SUDReport 已同步为提供的 `0.0.0.106` 包，SUDGI 的音频依赖一并同步。HelloSudPlus 最低版本为 iOS 15。

本应用使用仓库内的 `SUDGIWrapper` 和 `SudGameHelper`。其他历史 Example 仍使用各自 Podfile 声明的依赖版本；本次 SDK 及主应用构建验证以 HelloSudPlus 为范围。

## 验证

在本目录执行依赖安装与无签名构建：

```sh
pod install --no-repo-update
xcodebuild -workspace HelloSudPlus.xcworkspace -scheme HelloSudPlus \
  -configuration Debug -destination 'generic/platform=iOS' \
  -derivedDataPath /private/tmp/sud-plus-duo-build CODE_SIGNING_ALLOWED=NO build
```

实际 arm64 构建已通过。首次构建如缺少 BDAlphaPlayer 所需的 Metal 编译器，可用 Xcode 的组件管理或 `xcodebuild -downloadComponent MetalToolchain` 安装官方组件。

共享核心回归入口见 [Core Duo 测试](../../Tests/CoreDuo/README.md)，房间布局和 RTL 回归见 [Room layout Duo 测试](../../Tests/RoomLayoutDuo/README.md)。这些回归不连接真实游戏服务、RTC 或 IM 服务，不替代真机折叠操作验证。
