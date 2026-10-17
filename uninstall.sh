#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Siem <yan@zhiming.xyz>
#
# 卸载 install.sh 安装的 Yaru 主题（GTK + 图标 + 光标 + 外壳）
#
# 用法：
#   ./uninstall.sh              从当前用户卸载
#   ./uninstall.sh --system     从系统卸载（需要 sudo）
#   ./uninstall.sh --dry-run    只显示将删除什么
#
set -euo pipefail

MODE="user"
DRY_RUN=0
for arg in "$@"; do
    case "$arg" in
        --system)  MODE="system" ;;
        --dry-run) DRY_RUN=1 ;;
        -h|--help) awk 'NR>1 && /^#/ { if ($0 ~ /^# (SPDX-|Copyright )/) next; sub(/^# ?/,""); print; next } NR>1 {exit}' "${BASH_SOURCE[0]}"; exit 0 ;;
        *) echo "未知参数: $arg" >&2; exit 1 ;;
    esac
done

if [ "$MODE" = "system" ]; then
    DEST_THEMES="/usr/share/themes"
    DEST_ICONS="/usr/share/icons"
    LEGACY_THEMES=""
    LEGACY_ICONS=""
else
    DEST_THEMES="${XDG_DATA_HOME:-$HOME/.local/share}/themes"
    DEST_ICONS="${XDG_DATA_HOME:-$HOME/.local/share}/icons"
    LEGACY_THEMES="$HOME/.themes"
    LEGACY_ICONS="$HOME/.icons"
fi

SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

run() {
    if [ "$DRY_RUN" = "1" ]; then echo "  [dry-run] $*"; else "$@"; fi
}

remove_dir() {
    local dir="$1" link_dir="$2" name="$3"
    if [ -d "$dir/$name" ]; then
        echo "  删除 $dir/$name"
        run rm -rf "${dir:?}/$name"
    fi
    if [ -n "$link_dir" ] && [ -L "$link_dir/$name" ]; then
        echo "  删除软链接 $link_dir/$name"
        run rm -f "$link_dir/$name"
    fi
}

echo "==> 卸载 GTK 主题（$DEST_THEMES）"
for src in "$SELF_DIR/gtk"/*/; do
    remove_dir "$DEST_THEMES" "$LEGACY_THEMES" "$(basename "$src")"
done

echo "==> 卸载图标/光标主题（$DEST_ICONS）"
for src in "$SELF_DIR/icons"/*/; do
    remove_dir "$DEST_ICONS" "$LEGACY_ICONS" "$(basename "$src")"
done

echo "==> 完成。若当前正在使用被删除的主题，请切回 Adwaita 后重新登录。"
