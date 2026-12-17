战神助手 iOS 项目（Windows + 云端 macOS 构建）

项目包含：
- WarGodAssistant.xcodeproj：Xcode 项目文件
- WarGodAssistant/：SwiftUI 源码和 Info.plist
- codemagic.yaml：Codemagic 云端构建/上传工作流模板

重要：
1. 当前 Bundle ID 是示例值 com.example.WarGodAssistant，发布前必须换成你自己的唯一标识。
2. codemagic.yaml 中的 App Store Connect 集成名称、App ID、签名配置和导出配置需要在 Codemagic 后台按你的 Apple 账号完成配置；模板不能直接保证一键成功。
3. 需要 Apple Developer Program 会员和 App Store Connect 权限，才能上传 TestFlight。
4. 先把项目上传到你自己的 Git 仓库，再在 Codemagic 连接仓库并配置 iOS code signing。
5. 不要把 Apple ID 密码、证书私钥或 API 私钥发到聊天里。
6. 项目只提供独立地图示意、资料模板、灵敏度记录和手动战绩分析；不读取游戏内存、不注入游戏、不提供游戏内透视。地图和枪械演示数据需要替换为你有权使用的真实资料。

建议操作顺序：
A. 解压 ZIP。
B. 创建自己的 GitHub 私有仓库并上传项目文件。
C. 注册 Codemagic，连接仓库，选择 iOS workflow。
D. 在 Codemagic 的 App Store Connect integration 中按提示连接 Apple Developer 账号/API key。
E. 在 Apple Developer 后台创建 App ID，并把项目的 Bundle ID 改为相同值。
F. 配置签名证书与 provisioning profile，启动构建。
G. 构建上传成功后，在 App Store Connect > TestFlight 配置测试信息和测试组。
