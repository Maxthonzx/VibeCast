# 给朋友的 3 分钟安装指南

这份指南适合不懂代码、不想构建项目的 Mac 用户。

## 你会得到什么

VibeCast 可以让你在手机上用熟悉的输入法或语音输入，把文字同步写到 Mac 上的 Codex、Notion、聊天框或其他 App。

| 你需要 | 说明 |
|---|---|
| 一台 MacBook | macOS 13 Ventura 或更新版本 |
| 一台手机 | iPhone Safari 或 Android Chrome 都可以 |
| 一个安装包 | 通常叫 `VibeCast-friend-pack-版本号.zip` |
| 同一个网络 | 第一次建议 Mac 和手机连同一个 Wi-Fi |

## 安装

1. 解压朋友发给你的 `VibeCast-friend-pack-版本号.zip`。
2. 把 `VibeCast.app` 拖到 `Applications`。
3. 打开 `VibeCast.app`。
4. 如果 macOS 提示无法打开，进入“系统设置 → 隐私与安全性”，允许打开这个 App。
5. 菜单栏会出现 `VC` 图标。

## 授权

VibeCast 需要“辅助功能”权限，才能把文字写进你选择的目标 App。

1. 打开“系统设置 → 隐私与安全性 → 辅助功能”。
2. 打开 `VibeCast` 的开关。
3. 回到菜单栏 `VC`，确认它显示“辅助功能：已授权”。

如果已经打开开关但仍显示未授权，退出 VibeCast 后重新打开；必要时把开关关掉再打开一次。

## 连接手机

1. 点击 Mac 菜单栏里的 `VC`。
2. 点击“复制访问地址（含令牌）”。
3. 把地址发到自己的手机，或用通用剪贴板直接粘贴到手机浏览器。
4. iPhone 用 Safari 打开，Android 用 Chrome 打开。
5. 页面打开后，可以添加到主屏幕，下次像 App 一样进入。

不要把含 `token=` 的地址发给别人。它是你的本地控制入口。

## 第一次使用

1. 在 Mac 上打开你想输入文字的目标 App，例如 Codex、Notion 或 TextEdit。
2. 在 VibeCast 菜单栏点击“打开配置页面...”。
3. 启用目标 App，必要时选择它的 Bundle ID。
4. 点击“测试”，确认能写入测试文本。
5. 手机上选择目标卡片，点击文本框，用键盘或语音输入。
6. 确认文字同步到 Mac 后，再点“发送”。

## 外出使用

如果你的手机用 5G，Mac 连咖啡店 Wi-Fi，普通局域网地址通常打不开。推荐使用 Tailscale，步骤见 [外出异网使用指南](REMOTE_USE.md)。

## 遇到问题

先看 [新手排障指南](TROUBLESHOOTING_FRIENDLY.md)。最常见的问题通常是：没给辅助功能权限、手机和 Mac 不在同一网络、复制的是旧地址、目标 App 没有正确聚焦。
