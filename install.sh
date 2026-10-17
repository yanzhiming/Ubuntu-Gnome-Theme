#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Siem <yan@zhiming.xyz>
#
# Ubuntu Yaru 主题包安装器（GTK + 图标 + 光标 + 跨版本 GNOME Shell）
#
# 用法：
#   ./install.sh              安装到当前用户
#   ./install.sh --system     安装到系统目录（/usr/share，需要 sudo）
#   ./install.sh --no-shell   不安装 gnome-shell 外壳主题
#   ./install.sh --no-icons   不安装图标/光标主题
#   ./install.sh --list       列出包内可用的 shell 主题版本
#   ./install.sh --dry-run    只显示将要做什么，不落盘
#
set -euo pipefail

SELF_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
GTK_SRC="$SELF_DIR/gtk"
ICON_SRC="$SELF_DIR/icons"
SHELL_SRC="$SELF_DIR/gnome-shell"

MODE="user"
DO_SHELL=1
DO_ICONS=1
DRY_RUN=0

for arg in "$@"; do
    case "$arg" in
        --system)    MODE="system" ;;
        --no-shell|--gtk-only) DO_SHELL=0 ;;
        --no-icons)  DO_ICONS=0 ;;
        --dry-run)   DRY_RUN=1 ;;
        --list)
            echo "包内可用的 gnome-shell 主题版本："
            for d in "$SHELL_SRC"/gnome-*; do
                [ -d "$d" ] && echo "  GNOME $(basename "$d" | sed 's/gnome-//')"
            done
            exit 0
            ;;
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

run() {
    if [ "$DRY_RUN" = "1" ]; then echo "  [dry-run] $*"; else "$@"; fi
}

# rust-coreutils 的 mkdir -p 在目录已存在时会报错（GNU 版不会），做兼容
ensure_dir() {
    [ -d "$1" ] && return 0
    if [ "$DRY_RUN" = "1" ]; then echo "  [dry-run] mkdir -p $1"; else mkdir -p "$1"; fi
}

# shell 主题必须是真实目录：发行版常用符号链接指到系统主题目录，
# 那套相对路径在用户目录下会变成死链，必须先删掉。
force_dir() {
    if [ -L "$1" ]; then
        if [ "$DRY_RUN" = "1" ]; then echo "  [dry-run] rm -f $1 （符号链接）"; else rm -f "$1"; fi
    elif [ -d "$1" ]; then
        return 0
    fi
    if [ "$DRY_RUN" = "1" ]; then echo "  [dry-run] mkdir -p $1"; else mkdir -p "$1"; fi
}

link_legacy() {
    # 为 GTK3 时代的老程序建立 ~/.themes / ~/.icons 软链接
    local link_dir="$1" real_dir="$2" name="$3"
    [ -z "$link_dir" ] && return 0
    ensure_dir "$link_dir"
    if [ "$DRY_RUN" != "1" ] && [ ! -e "$link_dir/$name" ]; then
        ln -s "$real_dir/$name" "$link_dir/$name"
    fi
}

# ---------- 探测 GNOME Shell 版本 ----------
SHELL_VER=""
if command -v gnome-shell >/dev/null 2>&1; then
    SHELL_VER="$(gnome-shell --version 2>/dev/null | grep -oE '[0-9]+' | head -1 || true)"
fi
if [ -z "$SHELL_VER" ]; then
    SHELL_VER="$(gsettings get org.gnome.shell 'shell-version' 2>/dev/null | grep -oE '[0-9]+' | head -1 || true)"
fi

echo "==> 主题目录: $DEST_THEMES"
echo "==> 图标目录: $DEST_ICONS"
if [ -n "$SHELL_VER" ]; then
    echo "==> 检测到 GNOME Shell: $SHELL_VER"
else
    echo "==> 未检测到 GNOME Shell（可能不是 GNOME 桌面），将跳除外壳主题"
    DO_SHELL=0
fi

# ---------- GTK 主题 ----------
echo
echo "==> 安装 GTK 应用主题"
for src in "$GTK_SRC"/*/; do
    name="$(basename "$src")"
    echo "  $name"
    ensure_dir "$DEST_THEMES/$name"
    run cp -a "${src}." "$DEST_THEMES/$name/"
    link_legacy "$LEGACY_THEMES" "$DEST_THEMES" "$name"
done

# ---------- 图标 / 光标主题 ----------
if [ "$DO_ICONS" = "1" ]; then
    echo
    echo "==> 安装图标与光标主题"
    for src in "$ICON_SRC"/*/; do
        name="$(basename "$src")"
        if [ -d "${src}cursors" ]; then
            echo "  $name（含光标）"
        else
            echo "  $name"
        fi
        ensure_dir "$DEST_ICONS/$name"
        run cp -a "${src}." "$DEST_ICONS/$name/"
        link_legacy "$LEGACY_ICONS" "$DEST_ICONS" "$name"
        if [ "$DRY_RUN" != "1" ] && command -v gtk-update-icon-cache >/dev/null 2>&1; then
            gtk-update-icon-cache -q -t -f "$DEST_ICONS/$name" 2>/dev/null || true
        fi
    done
else
    echo
    echo "==> 跳过图标/光标主题（--no-icons）"
fi

# ---------- 外壳主题 ----------
pick_shell_dir() {
    local want="$1" best="" bestn=0 fallback="" fallbackn=99999
    for d in "$SHELL_SRC"/gnome-*; do
        [ -d "$d" ] || continue
        local n; n="$(basename "$d" | sed 's/gnome-//')"
        if [ "$n" = "$want" ]; then echo "$d"; return 0; fi
        if [ "$n" -lt "$want" ] && [ "$n" -gt "$bestn" ]; then best="$d"; bestn="$n"; fi
        if [ "$n" -gt "$want" ] && [ "$n" -lt "$fallbackn" ]; then fallback="$d"; fallbackn="$n"; fi
    done
    [ -n "$best" ] && { echo "$best"; return 0; }
    [ -n "$fallback" ] && { echo "$fallback"; return 0; }
    return 1
}

if [ "$DO_SHELL" = "1" ]; then
    SHELL_DIR="$(pick_shell_dir "$SHELL_VER")" || { echo "错误：包内没有可用的 shell 主题" >&2; exit 1; }
    SHELL_PICKED="$(basename "$SHELL_DIR" | sed 's/gnome-//')"

    echo
    if [ "$SHELL_PICKED" = "$SHELL_VER" ]; then
        echo "==> 安装 gnome-shell 主题: GNOME $SHELL_PICKED（完全匹配）"
    else
        echo "==> 安装 gnome-shell 主题: GNOME $SHELL_PICKED（注意：你的外壳是 $SHELL_VER，非精确匹配）"
        echo "    外壳主题 CSS 与 GNOME 版本强绑定，可能出现个别控件错位或样式缺失。"
    fi

    for t in "$SHELL_DIR"/*/; do
        name="$(basename "$t")"
        echo "  $name/gnome-shell"
        force_dir "$DEST_THEMES/$name/gnome-shell"
        run cp -a "${t}." "$DEST_THEMES/$name/gnome-shell/"
    done
else
    echo
    echo "==> 跳过 gnome-shell 主题"
fi

# ---------- 收尾 ----------
echo
echo "==> 完成。"
cat <<'TIP'

接着在「优化」(Tweaks) → 外观 里选择：

  应用程序  → Yaru / Yaru-dark（或其配色变体）
  图标      → Yaru
  光标      → Yaru（光标随图标主题一起安装，大小建议 24）
  外壳主题  → Yaru / Yaru-dark（需 User Themes 扩展）

GNOME 43 及以上换外壳主题需要 User Themes 扩展：
  Debian/Ubuntu: sudo apt install gnome-shell-extension-user-theme
  Fedora:        sudo dnf install gnome-shell-extension-user-theme
  或从 extensions.gnome.org 安装 "User Themes"

命令行一键设置（可选）：
  gsettings set org.gnome.desktop.interface gtk-theme 'Yaru-dark'
  gsettings set org.gnome.desktop.interface icon-theme 'Yaru'
  gsettings set org.gnome.desktop.interface cursor-theme 'Yaru'
  gsettings set org.gnome.desktop.interface cursor-size 24

外壳主题换完若界面错乱，恢复默认：
  gnome-extensions disable user-theme@gnome-shell-extensions.gcampax.github.com
TIP
