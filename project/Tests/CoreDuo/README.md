# Duo 共享核心回归

安装 HelloSudPlus 的 Pods 后，在仓库根目录指定一个已安装运行时的模拟器执行：

```sh
SUD_RUBY=ruby project/Tests/CoreDuo/run-tests.sh "$PWD" SIMULATOR_UDID
```

Ruby 需要安装 CocoaPods 的 `xcodeproj` gem。脚本只操作指定模拟器；如果由脚本启动，结束后恢复为关闭状态。生成工程、DerivedData、日志和 XCTest 结果均写入临时目录；可用 `SUD_CORE_TEST_WORK_ROOT` 指定临时缓存目录。

## 覆盖范围

八项测试编译实际的 Wrapper Model/State、`SudFSMMGDecorator`、`SudGameBaseEventHandler` 和 MJExtension 源码，覆盖：

- 默认 `autoScale = 1` 与显式设为 `0` 的序列化。
- 配置回调无 listener、listener 成功、listener 失败，以及 BaseEventHandler 透传时均只完成一次。
- 同一 UIView 在折叠、展开和横屏尺寸之间变化后的视图信息。
- 四边安全区、渲染 `scale = 3` 与 `nativeScale ≈ 2.807` 不一致，以及窗口倍率独立于主屏幕的情况。
- 复用宿主返回的 point 模型时，不发生累计放大，查询也不强制触发布局。

测试导入实际 XCFramework 的声明，通过 `-fno-autolink` 避免加载其二进制；仅替换未执行的 `SudFSTAPPDecorator` 服务。每项均断言真实 SUDGI 类未加载，不初始化 SDK、不连接游戏、广告或业务后端。

## 已执行结果

八项用例已在 iOS 27.2 的 iPhone Duo 模拟器执行，全部通过。测试宿主最低版本为 iOS 15，XCTest bundle 为 iOS 17，以匹配当前 XCTest 框架；这不代表已在 iOS 15 运行时执行。UIView/window/screen fixture 模拟几何变化，不代替真实折叠操作及游戏集成验证。HelloSudPlus 主 App 的 arm64 无签名构建另行验证通过。
