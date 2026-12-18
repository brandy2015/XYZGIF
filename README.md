# XYZGIF

## 当前维护方式 / Maintained distribution

 只维护 Swift Package Manager。Xcode → Add Package Dependencies，使用 `https://github.com/brandy2015/XYZGIF.git`，选择 **Branch: `main`**，链接 `XYZGIF`。最低 iOS/iPadOS 18，使用 Swift 6 语言模式。现有应用应提交 `Package.resolved`，并移除同一产品及共有依赖的 CocoaPods 链接，避免重复链接。

 SwiftPM is the only maintained distribution. Add the URL above using the `main` branch and select `XYZGIF`. Existing CocoaPods releases and tags remain available but receive no new updates. Any CocoaPods instructions below are historical only. [Historical source](https://github.com/brandy2015/XYZGIF/tree/4f9f64e418b0c6b2d9c1782c5926051e7c5b5179) · [SwiftPM details](SPM_SUPPORT.md).

 Easy way in Swift
自用的HUD



## Requirements
* Xcode 12.3 or higher
* iOS 13.0 or higher (may work on previous versions, just did not test it)
* ARC
* Swift 5.3

## Demo



## Installation

### CocoaPods（历史资料，不再维护）
``` ruby
pod 'XYZGIF'
```

## SwiftPM / SPM
iOS/iPadOS 18+、Swift 6。Xcode 添加 https://github.com/brandy2015/XYZGIF.git，选择 `main` 分支和 `XYZGIF` 产品。安装示例及测试范围见 [SPM_SUPPORT.md](SPM_SUPPORT.md)。
