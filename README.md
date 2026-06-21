<h1 align="center">这是 Maxthonzx fork 的新手友好版本</h1>

<p align="center">
  本分支面向不熟悉 GitHub、命令行和本地构建的 Mac 用户，重点补充“让 AI Agent 帮你安装/打包/排障”的使用说明。
  <br />
  原版项目请看：
  <a href="https://github.com/Pls-1q43/VibeCast">Pls-1q43/VibeCast</a>
</p>

## 让 AI Agent 帮你安装

如果你不懂代码，也不想自己研究构建命令，可以把这个 fork 项目地址发给你常用的 AI Agent，让它在你的 Mac 上帮你完成克隆、构建、启动和手机连接验证。

| 使用方式 | 适合谁 | 你需要做什么 |
|---|---|---|
| 让 AI Agent 全程处理 | 不懂 GitHub / 不想碰命令行 | 把下面提示词发给 AI Agent |
| 自己下载朋友安装包 | 只想直接使用 App | 看 [给朋友的 3 分钟安装指南](docs/FRIENDLY_INSTALL.md) |
| 外出异网使用 | 手机 5G、Mac 咖啡店 Wi-Fi | 看 [外出异网使用指南](docs/REMOTE_USE.md) |

可以直接复制这段提示词：

```text
请帮我在这台 macOS 电脑上部署 VibeCast 的新手友好 fork 版本：

项目地址：https://github.com/Maxthonzx/VibeCast
推荐分支：friend-install-experience

我的目标：
1. 不要求我理解代码细节；
2. 帮我克隆项目并切到推荐分支；
3. 检查 Node.js、npm、Swift、Xcode Command Line Tools 是否可用；
4. 如果依赖缺失，请先告诉我需要安装什么；
5. 构建 Web 资源和 macOS App；
6. 生成可以发给朋友的安装包；
7. 启动 VibeCast.app；
8. 告诉我如何给 VibeCast 授权“辅助功能”；
9. 帮我确认 Mac 的 8787 端口是否已监听；
10. 告诉我手机应该怎么打开访问地址；
11. 如果我的手机和 Mac 不在同一个网络，请优先指导我使用 Tailscale；
12. 不要把含 token 的完整访问地址发到公开聊天里。

请优先执行这些命令：

git clone https://github.com/Maxthonzx/VibeCast.git
cd VibeCast
git switch friend-install-experience
bash scripts/package_friend_release.sh
open dist/VibeCast.app

完成后请给我：
1. App 路径；
2. 朋友安装包路径；
3. 手机连接步骤；
4. 常见问题排查步骤。
```

<p align="center">
  <img src="brand/vibecast-logo.svg" alt="VibeCast" width="360" />
</p>

<h1 align="center">VibeCast</h1>

<p align="center">
  把手机变成 macOS 的远程语音文本输入面板，专为 Vibe Coding 设计。
</p>

<p align="center">
  <a href="#vibecast">中文</a> ·
  <a href="docs/i18n/en/README.md">English</a> ·
  <a href="docs/i18n/ja/README.md">日本語</a> ·
  <a href="docs/i18n/ko/README.md">한국어</a> ·
  <a href="docs/i18n/es/README.md">Español</a> ·
  <a href="docs/i18n/hi/README.md">हिन्दी</a> ·
  <a href="docs/i18n/ar/README.md">العربية</a>
</p>

VibeCast 把手机变成 Mac 上的高效输入面板：手机负责用你熟悉的系统输入法或微信输入法完成语音转文字，Mac 负责把文本实时镜像到 Codex、WorkBuddy、Notion、CodeBuddyCN、CodeBuddy 或任意自定义目标应用，并在最终文本同步完成后执行发送。

它的体验很直接：拿起手机说话，在 Mac 上写入；在手机上修改，在 Mac 上同步；确认后发送，让 Vibe Coding 的输入节奏跟上你的思路。

## 给朋友安装

如果你不是开发者，优先看这条路径：下载别人打好的 VibeCast 包，打开 App，给辅助功能权限，然后用手机浏览器连接 Mac。

| 你是谁 | 入口 |
|---|---|
| 只想安装使用 | [3 分钟安装指南](docs/FRIENDLY_INSTALL.md) |
| 手机和 Mac 经常不在同一个网络 | [外出异网使用指南](docs/REMOTE_USE.md) |
| 页面连不上或写不进去 | [新手排障指南](docs/TROUBLESHOOTING_FRIENDLY.md) |
| 想打包发给朋友 | 运行 `bash scripts/package_friend_release.sh` |

## 界面截图

| 手机端输入面板 | 目标 App 配置页 |
|---|---|
| <img src="marketing/x-launch/vibecast-mobile.png" alt="VibeCast 手机端输入面板" width="320" /> | <img src="marketing/x-launch/vibecast-config.png" alt="VibeCast 目标 App 配置页" width="520" /> |

<p align="center">
  <img src="marketing/x-launch/vibecast-notion-ai.png" alt="Notion AI 输入框中的 VibeCast 示例文字" width="760" />
</p>

## 核心价值

| 能力 | 体验 |
|---|---|
| 手机即输入面板 | 手机浏览器打开 Mac 提供的页面即可使用，也可以添加到主屏幕 |
| 熟悉的语音输入 | 继续使用系统输入法、微信输入法或你喜欢的手机输入法 |
| 多目标草稿 | Codex / WorkBuddy / Notion / CodeBuddyCN / CodeBuddy 与自定义 App 拥有独立草稿和同步状态 |
| 实时文本镜像 | 手机文本通过 WebSocket 快照同步到 Mac 目标输入框 |
| 发送前确认 | VibeCast 等待最终 revision 写入成功，再执行 Enter、快捷键或仅同步动作 |
| 本地优先隐私 | 网页不请求麦克风权限，不传输音频，诊断日志不记录正文或令牌 |
| 可配置目标 | 配置 Bundle ID、聚焦方式、写入方式、发送方式和安全写入护栏 |
| 多语言体验 | 手机端、配置页、macOS 菜单和用户文档支持 7 种语言 |

## 相比连续麦克风

与 iPhone/Mac 连续麦克风功能相比，本项目解决了：

1. 连续麦克风连接不稳定。
2. iPhone 在连续麦克风状态下不能有其他操作。
3. 不能快速切换 Mac 端的目标 App。
4. 连续麦克风本质需先唤醒 Mac 端语音输入法，手不能离开键盘。
5. 连续麦克风不支持 Android 机。

## 快速上手指南

1. 在 Mac 上启动 VibeCast，菜单栏出现 VibeCast 图标。
2. 选择复制访问地址。
3. 在同 WiFi 的手机浏览器中打开该地址。
4. 在手机页面选择 Codex、Notion 或任意已配置目标。
5. 用手机输入法或语音输入，文本实时出现在 Mac 端对应 App。
6. 点击“发送”，VibeCast 确认最终文本已同步后执行目标应用发送动作。

## 系统要求

- macOS 13 Ventura 及以上
- Xcode Command Line Tools，Swift 5.9+
- Node.js 18+
- 手机浏览器
- Mac 和手机可互相访问的本地网络
- macOS 辅助功能权限，用于激活应用、聚焦输入框、写入文本和发送

## 本地构建

```bash
# 构建手机端页面，产物进入 Mac App 资源目录
cd web
npm install
npm run build

# 打包 macOS 菜单栏 App
cd ..
bash scripts/build_app.sh

# 启动
open dist/VibeCast.app
```

首次启动后：

1. 在 macOS 系统设置里授予 VibeCast 辅助功能权限。
2. 菜单栏点击“打开配置页面…”，启用需要的目标或添加自定义 App。
3. 为目标配置 Bundle ID、聚焦策略、写入方式和发送方式。
4. 菜单栏点击“复制访问地址（含令牌）”，用手机浏览器打开。

如果 npm 受到本机 preload 环境影响并报 `genie-safe-delete` 相关错误，使用 `NODE_OPTIONS=""` 清空该环境变量。

## 开发与测试

```bash
# Web
cd web
NODE_OPTIONS="" npm test
NODE_OPTIONS="" npm run typecheck
NODE_OPTIONS="" npm run build

# Mac
cd mac
swift test
swift build
```

## 项目结构

```text
VibeCast/
├── mac/                    # Swift 菜单栏服务、HTTP/WS、Accessibility、配置、诊断
├── web/                    # 手机端页面与配置页，TypeScript + Vite
├── shared/protocol.md      # WebSocket 同步协议对齐来源
├── docs/                   # 中文用户文档
├── docs/i18n/              # English / 日本語 / 한국어 / Español / हिन्दी / العربية
├── brand/                  # Logo、App Icon、菜单栏图标
└── scripts/                # 构建脚本
```

## 文档

- [给朋友的 3 分钟安装指南](docs/FRIENDLY_INSTALL.md)
- [外出异网使用指南](docs/REMOTE_USE.md)
- [新手排障指南](docs/TROUBLESHOOTING_FRIENDLY.md)
- [安装与使用](docs/INSTALL.md)
- [目标应用配置](docs/CONFIGURATION.md)
- [架构说明](docs/ARCHITECTURE.md)
- [安全与隐私](docs/SECURITY.md)
- [排障指南](docs/TROUBLESHOOTING.md)
- [能力边界与最佳实践](docs/KNOWN_LIMITS.md)
- [卸载](docs/UNINSTALL.md)
- [同步协议](shared/protocol.md)

## 安全与隐私

VibeCast 专注文本流。语音识别发生在手机输入法内部，VibeCast 网页只接收输入法写入的文字：

- 网页不请求麦克风权限。
- VibeCast 不接收、传输或保存音频。
- Mac 端不把用户文本发送给外部服务。
- 文本同步通过 Mac 本机服务完成。
- 配对令牌保护 WebSocket 连接。
- 诊断日志只记录事件、目标、revision、文本长度和短哈希。

完整说明见 [安全与隐私](docs/SECURITY.md)。

## 致谢

首先感谢原作者与原版项目：[Pls-1q43/VibeCast](https://github.com/Pls-1q43/VibeCast)。这个 fork 版本基于原项目补充了面向新手和朋友分发的安装说明、异网使用说明与 AI Agent 部署提示词。

也感谢 OpenAI 与 Codex 对本 fork 版本的新手体验文档和打包流程优化提供帮助。

## License

VibeCast is released under the [MIT License](LICENSE).
