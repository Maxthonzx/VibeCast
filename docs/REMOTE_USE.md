# 外出异网使用指南

VibeCast 默认适合“手机和 Mac 在同一个局域网”的场景。外出时常见情况是：手机用 5G，Mac 连咖啡店 Wi-Fi，或者 Mac 连另一个手机热点。这时手机通常无法直接访问 Mac 的 `192.168.x.x` 或 `10.x.x.x` 地址。

## 推荐方案

| 方案 | 推荐程度 | 适合场景 | 说明 |
|---|---:|---|---|
| Tailscale | 高 | 手机 5G，Mac 任意网络 | 把你的设备放到同一个私有虚拟网络 |
| 手机热点 | 中 | 手机和 Mac 都连同一台手机热点 | 简单，但部分热点会隔离设备 |
| Cloudflare Tunnel / ngrok | 低 | 需要临时公网入口 | 风险更高，只建议熟悉安全设置的人使用 |

## Tailscale 使用方式

1. Mac 安装并登录 Tailscale。
2. iPhone 或 Android 安装 Tailscale App，并登录同一个账号。
3. 确认两台设备都在线。
4. 在 Mac 上启动 VibeCast。
5. 在 Mac 终端查看 Tailscale 地址：

   ```bash
   tailscale ip -4
   ```

6. 从 VibeCast 菜单栏复制普通访问地址，例如：

   ```text
   http://192.168.1.23:8787/?token=...
   ```

7. 把地址中的局域网 IP 换成 Tailscale IP，例如：

   ```text
   http://100.105.12.76:8787/?token=...
   ```

8. 手机浏览器打开替换后的地址。

## 为什么推荐 Tailscale

| Dimension | 普通 Wi-Fi 地址 | Tailscale 地址 |
|---|---|---|
| 手机 5G 可用 | 通常不可用 | 可用 |
| Mac 换网络 | 地址经常变化 | 地址基本稳定 |
| 暴露范围 | 当前局域网 | 你的 Tailscale 私有网络 |
| VibeCast 是否要改 | 不需要 | 不需要 |

VibeCast 手机页会自动连接当前页面同一个 host 的 `/ws`，所以只要页面是从 Tailscale IP 打开的，WebSocket 同步也会走 Tailscale。

## 不建议直接公网暴露

不要把 VibeCast 的 `8787` 端口直接做路由器端口转发，也不要随意公开含 `token=` 的 URL。

| 风险 | 说明 |
|---|---|
| URL 泄露 | 含 token 的地址相当于控制入口 |
| 明文 HTTP | VibeCast 默认是本地 HTTP，不适合裸露公网 |
| 写入权限 | 成功连接后可以控制目标 App 的输入行为 |

如果必须用 Cloudflare Tunnel 或 ngrok，建议只临时开启，用完关闭，并重新生成配对令牌。

## 快速判断问题

| 现象 | 判断 |
|---|---|
| 手机打不开 `192.168.x.x` 地址 | 手机和 Mac 不在同一个局域网 |
| 手机打不开 Tailscale 地址 | 检查手机 Tailscale 是否在线 |
| 页面打开但显示未连接 | 检查 URL 里是否有 `token=` |
| Mac 换了网络后打不开 | 重新复制地址，或改用 Tailscale IP |
