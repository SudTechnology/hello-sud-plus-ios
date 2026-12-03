[English](README_en.md)

# SwiftDemo of SUDGI

- 第一步，使用 Xcode 打开 `QuickStartSwiftDemo.xcodeproj`，等待 Swift Package Manager 解析依赖。

  工程通过本仓库 `project/Package.swift` 接入本地 `SUDGIWrapper`。SDK 使用官方线上包 `https://github.com/SUD-GLOBAL/sud-gi-ios.git`，固定版本 `3.0.0`，选择 `SUDGI` 产品。配套的 `SUDCoreKit`、`SUDReport` 和音频库由官方包自动引入。`MJExtension 3.4.2` 和 `SnapKit 5.7.1` 使用各自的 GitHub Swift Package。

  官方包的添加方式见 [OpenPaaS 集成指引](https://github.com/SudTechnology/Hello-SUD-OpenPaaS-iOS#swift-package-manager)。

  命令行可以在本目录解析依赖并执行无签名构建。

  ```sh
  xcodebuild -resolvePackageDependencies -project QuickStartSwiftDemo.xcodeproj -scheme QuickStartSwiftDemo
  xcodebuild -project QuickStartSwiftDemo.xcodeproj -scheme QuickStartSwiftDemo \
    -configuration Debug -destination 'generic/platform=iOS' CODE_SIGNING_ALLOWED=NO build
  ```

- 第二步：复制可复用代码文件到项目中 SudGameHelper
- 第三步：创建项目桥接文件 xxxx-Bridging-Header.h 并在里面引入游戏操作头文件
  ```objc
   #import "SudGameManager.h"
  ```
- 第四步：创建继承于游戏 SudGameBaseEventHandler 操作类，并实现必要返回数据，参考 QuickStartSudGameEventHandler
- 第五步：在使用游戏的地方创建游戏操作对象，实现加载并销毁

  ```objc
   // game operation object
   let gameEventHandler:QuickStartSudGameEventHandler = QuickStartSudGameEventHandler()
   let sudGameManager = SudGameManager()

       /// Load game
   func loadGame(gameId: Int64) {
       // Set the required parameters for loading SudMGP
       let sudGameConfigModel = SudGameLoadConfigModel()

       // Application ID
       sudGameConfigModel.appId = SUDMGP_APP_ID
       // Application key
       sudGameConfigModel.appKey = SUDMGP_APP_KEY
       // Set to YES during the test and NO when publishing online
       sudGameConfigModel.isTestEnv = true
       // ID of the game to be loaded
       sudGameConfigModel.gameId = gameId
       // Assign a game room, and people with the same room number are in the same game hall
       sudGameConfigModel.roomId = self.roomId
       // Configure the in-game display language
       sudGameConfigModel.language = "us-EN"
       // Game display view
       sudGameConfigModel.gameView = self.gameView
       // Current user id
       sudGameConfigModel.userId = self.userId

       self.sudGameManager.loadGame(sudGameConfigModel, success: nil, fail: nil)
   }

   /// Destroy game
   func destroyGame() {
       self.sudGameManager.destroyGame()
   }
  ```
