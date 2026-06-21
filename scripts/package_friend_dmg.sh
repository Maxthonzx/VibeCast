#!/usr/bin/env bash
# Build a simple DMG for non-technical friends.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIST="$ROOT/dist"
VERSION="${VERSION:-0.1.0}"
PACK_DIR="$DIST/VibeCast-friend-pack-$VERSION"
DMG="$DIST/VibeCast-friend-pack-$VERSION.dmg"
STAGING="$(mktemp -d "${TMPDIR:-/tmp}/vibecast-dmg.XXXXXX")"

cleanup() {
  rm -rf "$STAGING"
}
trap cleanup EXIT

need_cmd() {
  command -v "$1" >/dev/null 2>&1 || {
    echo "缺少命令：$1"
    exit 1
  }
}

need_cmd bash
need_cmd ditto
need_cmd hdiutil

if [ ! -d "$PACK_DIR" ]; then
  echo "==> 未找到朋友安装包目录，先生成 zip 安装包"
  bash "$ROOT/scripts/package_friend_release.sh"
fi

echo "==> 组装 DMG 内容"
ditto --norsrc "$PACK_DIR/VibeCast.app" "$STAGING/VibeCast.app"
cp "$PACK_DIR/START_HERE.txt" "$STAGING/START_HERE.txt"
cp "$PACK_DIR/README-FIRST.md" "$STAGING/README-FIRST.md"
mkdir -p "$STAGING/docs"
cp "$PACK_DIR/docs/REMOTE_USE.md" "$STAGING/docs/REMOTE_USE.md"
cp "$PACK_DIR/docs/TROUBLESHOOTING.md" "$STAGING/docs/TROUBLESHOOTING.md"
ln -s /Applications "$STAGING/Applications"

rm -f "$DMG"
echo "==> 生成 DMG"
hdiutil create \
  -volname "VibeCast Friend Pack $VERSION" \
  -srcfolder "$STAGING" \
  -ov \
  -format UDZO \
  "$DMG"

echo "==> 完成: $DMG"
