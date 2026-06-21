#!/usr/bin/env bash
# Build a shareable zip for non-technical friends.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/dist"
VERSION="${VERSION:-0.1.0}"
PACK_DIR="$DIST/VibeCast-friend-pack-$VERSION"
PACK_ZIP="$DIST/VibeCast-friend-pack-$VERSION.zip"

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "缺少命令：$1"
    exit 1
  }
}

need_cmd ditto
need_cmd bash

echo "==> 构建 VibeCast.app"
bash "$ROOT/scripts/build_app.sh"

APP="$DIST/VibeCast.app"
[ -d "$APP" ] || {
  echo "未找到 $APP"
  exit 1
}

echo "==> 组装朋友安装包"
rm -rf "$PACK_DIR" "$PACK_ZIP"
mkdir -p "$PACK_DIR/docs"

ditto --norsrc "$APP" "$PACK_DIR/VibeCast.app"
cp "$ROOT/docs/FRIENDLY_INSTALL.md" "$PACK_DIR/README-FIRST.md"
cp "$ROOT/docs/REMOTE_USE.md" "$PACK_DIR/docs/REMOTE_USE.md"
cp "$ROOT/docs/TROUBLESHOOTING_FRIENDLY.md" "$PACK_DIR/docs/TROUBLESHOOTING.md"

cat > "$PACK_DIR/START_HERE.txt" <<'TXT'
VibeCast 朋友安装包

1. 把 VibeCast.app 拖到 Applications。
2. 打开 VibeCast。
3. 在 系统设置 -> 隐私与安全性 -> 辅助功能 里授权 VibeCast。
4. 点击菜单栏 VC 图标，复制访问地址，用手机浏览器打开。

如果手机和 Mac 不在同一个网络，请看 docs/REMOTE_USE.md。
TXT

echo "==> 生成 zip"
( cd "$DIST" && ditto -c -k --norsrc --keepParent "$(basename "$PACK_DIR")" "$PACK_ZIP" )

echo "==> 完成: $PACK_ZIP"
