# XYZGIF SwiftPM support / 支持说明
iOS/iPadOS 18+, Swift 6 language mode, Swift tools 6.2+. In Xcode add the repository and select branch `main`.

```swift
.package(url: "https://github.com/brandy2015/XYZGIF.git", branch: "main")
.product(name: "XYZGIF", package: "XYZGIF")
// source:
import XYZGIF
```

- Dependencies: SwiftyGif 5.4.x (resolved 5.4.5), XYZPathKit and XYZTimeKit on their `main` branches. Do not link the original Pod and its SPM equivalent in the same target.
- GIF frames decode lazily on the export path instead of a competing preload queue. MP4 encoding stays on its serial writer queue; completion is delivered on MainActor.
- 保留原 Podspec；宿主按实际功能配置照片权限说明。迁移分支不是正式发行版。
- Verified: M6-2/Xcode 27.3, Swift 6.4.4, iOS 27.3 SDK, iOS 18.0 target consumer build. On existing iOS 27.3 iPhone simulator, a synthetic two-frame GIF was exported to a nonempty MP4 and completion executed on main (1/1).
- Not verified: iOS 18 runtime, real photo library, larger/malformed GIFs, CocoaPods host, release archive and hosted CI.

## Distribution policy

Only SwiftPM on `main` is maintained. Prior CocoaPods releases and tags are unchanged; [pre-cutover source](https://github.com/brandy2015/XYZGIF/tree/4f9f64e418b0c6b2d9c1782c5926051e7c5b5179). No CocoaPods release is part of this cutover.
