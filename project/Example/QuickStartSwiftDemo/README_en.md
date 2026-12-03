# SwiftDemo of SUDGI

- Step 1. Open `QuickStartSwiftDemo.xcodeproj` in Xcode and wait for Swift Package Manager to resolve dependencies.

  This repository's `project/Package.swift` builds the local `SUDGIWrapper` and depends on the `SUDGI` product from the official package `https://github.com/SUD-GLOBAL/sud-gi-ios.git`, pinned to `3.0.0`. The official package includes SUDCoreKit, SUDReport, and the audio libraries. `MJExtension 3.4.2` and `SnapKit 5.7.1` use their GitHub Swift Packages.

  See the [OpenPaaS integration guide](https://github.com/SudTechnology/Hello-SUD-OpenPaaS-iOS#swift-package-manager) for adding the official package.

  Resolve dependencies and run an unsigned build from this directory.

  ```sh
  xcodebuild -resolvePackageDependencies -project QuickStartSwiftDemo.xcodeproj -scheme QuickStartSwiftDemo
  xcodebuild -project QuickStartSwiftDemo.xcodeproj -scheme QuickStartSwiftDemo \
    -configuration Debug -destination 'generic/platform=iOS' CODE_SIGNING_ALLOWED=NO build
  ```

- 2: Copy reusable code files into the project under SudGameHelper.
- 3: Create a bridging header file named xxxx-Bridging-Header.h and import the game operation header files inside it:
  ```objc
   #import "SudGameManager.h"
  ```
- Step 4: Create a class that inherits from SudGameBaseEventHandler and implement the necessary return data, referencing QuickStartSudGameEventHandler.QuickStartSudGameEventHandler
- Step 5: Create a game operation object where the game is used, implementing load and destroy:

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
