# FoodLens（个人自用减肥记录 App）

SwiftUI + SwiftData，iOS 17+，零第三方依赖，本地优先。

## 在 Mac 上生成工程

### 方式一：用 XcodeGen（推荐）

```bash
brew install xcodegen
cd FoodLens
xcodegen generate
open FoodLens.xcodeproj
```

然后在 Xcode 里：
1. 选中 FoodLens target → Signing & Capabilities → Team 选个人开发者账号（Personal Team）。
2. 选真机运行。相册在模拟器可测，相机需真机。

### 方式二：手动新建

1. Xcode → File → New → Project → iOS → App，命名 `FoodLens`。
2. Interface 选 SwiftUI，Language 选 Swift，Storage 选 None（或 SwiftData）。
3. 删除模板自带的 `FoodLensApp.swift` 和 `ContentView.swift`，把本仓库 `FoodLens/FoodLens/` 下的 `FoodLensApp.swift` 及其余文件夹拖进工程（勾选 Copy items if needed，Add to target）。
4. Deployment Target 设为 iOS 17.0。
5. Info 里确认有 `NSCameraUsageDescription` 和 `NSPhotoLibraryUsageDescription`；无则 Target → Info → 添加。

## 当前实现状态

- 已完成：拍照/相册取图、占位识别（固定返回“米饭”）、本地种子营养库（28 条常见食物）、份量克数调整、营养计算、SwiftData 保存、记录列表、每日汇总。
- 识别目前是 `StubFoodRecognizer`，正式识别时替换 `RecognitionViewModel` 里的 `recognizer` 即可。
- 营养数据为参考值，存在误差，不具医疗级精度。

## 自用安装注意

- 免费开发者账号签名的 App 有效期 7 天，需用 AltStore / SideStore 等定期重签。
- 重签不卸载一般保留数据；换证书或卸载会丢记录，后续建议加导出功能。
- Windows 上无法编译/签名/安装 iOS App，本目录只是源码与工程配置，需在 Mac + Xcode 上生成工程。

## 没有 Mac 的构建方式（CI + Windows 签名安装）

无法在 Windows 上本地编译 iOS，但可以让 GitHub Actions 的 macOS 机器云构建，再在 Windows 上用 Sideloadly 签名安装到 iPhone：

1. 注册 GitHub，新建仓库，把本目录（`FoodLens/` 根目录，含 `project.yml`）推上去。公开仓库的 Actions 有免费额度，私有仓库会消耗额度，以 GitHub 官网为准。
2. 仓库 Actions 页面运行 `Build unsigned IPA` 工作流（也支持 push 到 main 自动触发）。
3. 下载产物 `FoodLens-unsigned-ipa` 中的 `FoodLens-unsigned.ipa`。
4. Windows 安装 [Sideloadly](https://sideloadly.io/)（或 AltServer/AltStore），USB 连接 iPhone，用 Apple ID 对 ipa 签名并安装。
5. iPhone 上：设置 → 通用 → VPN与设备管理 里信任开发者证书；iOS 16+ 需在 设置 → 隐私与安全性 打开"开发者模式"。
6. 免费 Apple ID 签名 7 天过期，到期后用 Sideloadly 重新签名安装，或装 AltStore 让电脑端 AltServer 自动续签。

注意：CI 产出的是未签名 ipa，不能直接安装，必须经 Sideloadly 等工具用你的 Apple ID 签名；相机功能需真机验证。
