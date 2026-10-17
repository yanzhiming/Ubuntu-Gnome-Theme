# Ubuntu Yaru 主题完整包（GTK + 图标 + 光标 + 跨版本 GNOME Shell）

从 Ubuntu 26.04 LTS 提取的官方 **Yaru** 主题全套：应用主题（GTK3/GTK4）、图标主题、
光标主题，以及针对**其他 GNOME 版本**分别收录的 **10 套**外壳（Shell）主题，
覆盖 GNOME 42 – 51。

> 提取自 `yaru-theme-gtk`、`yaru-theme-icon` 26.04.5.1ubuntu，外壳主题另取自
> Ubuntu 官方归档（含 old-releases）中各历史版本的 `yaru-theme-gnome-shell` 包。

---

## 目录结构

```
ubuntu-gnome-theme/
├── install.sh                     # 版本自适应安装脚本
├── uninstall.sh                   # 卸载脚本
├── README.md
├── NOTICE.md                      # 上游归属与逐目录许可证说明
├── LICENSE                        # GPL-3.0 全文
├── LICENSES/
│   ├── CC-BY-SA-4.0.txt           # icons/ 使用
│   └── LGPL-2.1.txt               # 外壳主题中 _common.scss 部分
├── gtk/                           # 应用主题（GTK3/GTK4）
│   └── Yaru/  Yaru-dark/  Yaru-blue/ … （20 个配色变体）
├── icons/                         # 图标主题（内含光标）
│   └── Yaru/  Yaru-dark/  Yaru-blue/ … （20 个配色变体）
│       └── Yaru/cursors/          # ← 296 个光标就在这里
└── gnome-shell/                   # 外壳主题（按 GNOME 大版本分支）
    ├── gnome-42/{Yaru,Yaru-dark}
    ├── gnome-43/{Yaru,Yaru-dark}
    ├── gnome-44/{Yaru,Yaru-dark}
    ├── gnome-45/{Yaru,Yaru-dark}
    ├── gnome-46/{Yaru,Yaru-dark}
    ├── gnome-47/{Yaru,Yaru-dark}
    ├── gnome-48/{Yaru,Yaru-dark}
    ├── gnome-49/{Yaru,Yaru-dark}
    ├── gnome-50/{Yaru,Yaru-dark}
    └── gnome-51/{Yaru,Yaru-dark}
```

**关于光标**：Ubuntu 的 Yaru 光标并不单独成包，而是作为
`/usr/share/icons/Yaru/cursors/` 存在于**图标主题内部**（296 个 Xcursor）。
装上 `icons/Yaru` 就同时获得图标与光标，主题名统一选 `Yaru` 即可。

---

## 兼容性

| 组件 | 依赖与兼容范围 |
|---|---|
| **GTK 应用主题** | GTK 3 ≥ 3.24、GTK 4 ≥ 4.6。用 `.gresource` 打包，路径无关，可跨发行版。 |
| **图标主题** | freedesktop Icon Theme 规范，任何支持图标主题的桌面（GNOME/KDE/Xfce/Cinnamon/MATE）都能用。 |
| **光标主题** | Xcursor 格式，X11 与 Wayland 通吃。 |
| **外壳主题** | 与 GNOME Shell 大版本强绑定，见下表（42–51 全覆盖）。 |

### 外壳主题版本对照

外壳主题的 CSS 依赖 gnome-shell 内部控件结构，每个大版本都会变，因此按版本分目录收录：

| GNOME | 目录 | 典型发行版 |
|---|---|---|
| 42 | `gnome-42` | Ubuntu 22.04 LTS、RHEL 9 |
| 43 | `gnome-43` | Ubuntu 22.10、Debian 12 (Bookworm) |
| 44 | `gnome-44` | Ubuntu 23.04、Fedora 38 |
| 45 | `gnome-45` | Ubuntu 23.10、Fedora 39 |
| 46 | `gnome-46` | Ubuntu 24.04 LTS、Fedora 40 |
| 47 | `gnome-47` | Ubuntu 24.10、Fedora 41 |
| 48 | `gnome-48` | Ubuntu 25.04、**Debian 13 (Trixie)**、Fedora 42 |
| 49 | `gnome-49` | Ubuntu 25.10、Fedora 43 |
| 50 | `gnome-50` | Ubuntu 26.04 LTS、Fedora 44 |
| 51 | `gnome-51` | Ubuntu 26.10 |

`install.sh` 会自动探测版本并优先选用**完全匹配**的一套；没有精确匹配时，
退而选择**不高于**当前版本的最新一套（宁可选择器冗余，也不要缺失），并明确告警。

GNOME 40 / 41 以及 3.3x 时代未收录（Ubuntu 21.04 及更早，对应包已不在主流归档中）。

---

## 安装

```bash
# 从仓库获取
git clone https://cnb.cool/yanzhiming/Ubuntu-Gnome-Theme.git
cd Ubuntu-Gnome-Theme

./install.sh --list      # 查看包内有哪些 shell 版本
./install.sh --dry-run   # 预演，不落盘
./install.sh             # 装到当前用户
./install.sh --system    # 装到 /usr/share（多用户共享，需 sudo）
./install.sh --no-icons  # 只要应用主题 + 外壳
./install.sh --no-shell  # 不要外壳主题（非 GNOME 桌面用）
```

安装位置：

| 模式 | 应用主题 | 图标/光标 | 兼容软链接 |
|---|---|---|---|
| 用户级 | `~/.local/share/themes/` | `~/.local/share/icons/` | `~/.themes/`、`~/.icons/` |
| 系统级 | `/usr/share/themes/` | `/usr/share/icons/` | — |

外壳主题会并入同名主题目录下的 `gnome-shell/` 子目录，这是 User Themes 扩展的约定路径。

### 选择主题

**图形界面**：打开「优化」Tweaks → 外观

- 应用程序 → `Yaru` / `Yaru-dark`（或配色变体）
- 图标 → `Yaru`
- 光标 → `Yaru`，大小建议 `24`
- 外壳主题 → `Yaru` / `Yaru-dark`

**命令行**：

```bash
gsettings set org.gnome.desktop.interface gtk-theme 'Yaru-dark'
gsettings set org.gnome.desktop.interface icon-theme 'Yaru'
gsettings set org.gnome.desktop.interface cursor-theme 'Yaru'
gsettings set org.gnome.desktop.interface cursor-size 24
```

### 启用外壳主题

GNOME 43 起必须装 **User Themes** 扩展：

```bash
sudo apt install gnome-shell-extension-user-theme    # Debian/Ubuntu
sudo dnf install gnome-shell-extension-user-theme    # Fedora
```

然后 Tweaks → 外观 → 外壳主题。出错时恢复默认：

```bash
gnome-extensions disable user-theme@gnome-shell-extensions.gcampax.github.com
```

### 卸载

```bash
./uninstall.sh            # 用户级
./uninstall.sh --system   # 系统级
```

---

## 已知限制

1. **libadwaita 应用不跟随 GTK 主题**。GNOME 原生应用（Files、Settings 等）自带配色，
   这是上游设计。想要全局统一需额外方案（如 `adw-gtk3` 或发行版补丁）。
2. **外壳主题非精确匹配时可能有瑕疵**：面板高度、弹窗圆角、开关控件等可能错位。
3. **图标主题的 `Inherits=Humanity,hicolor`**：`Humanity` 在多数发行版上不存在，
   会自动回退到 `hicolor`（所有系统都有），不影响使用；个别图标可能显示为通用图标。
4. **外壳主题只收录 `Yaru` / `Yaru-dark`**。上游在 GNOME ≤ 24.10 的包里还附带
   强调色外壳变体（`Yaru-blue`、`Yaru-purple` 等），为控制仓库体积未收录；
   应用主题与图标主题的 20 个配色变体则是完整的。
5. **未收录 HiDPI 变体**（原包的 `*-hdpi` / `*-xhdpi` 是 GTK3 整像素缩放时代的产物，
   现代 GNOME 用分数缩放，已无必要）。

---

## 来源与版本

| 组件 | deb 包 | 版本 |
|---|---|---|
| 应用主题 | `yaru-theme-gtk` | 26.04.5.1ubuntu |
| 图标 + 光标 | `yaru-theme-icon` | 26.04.5.1ubuntu |
| 外壳 (42) | `yaru-theme-gnome-shell` | 22.04.5 |
| 外壳 (43) | `yaru-theme-gnome-shell` | 22.10.3 |
| 外壳 (44) | `yaru-theme-gnome-shell` | 23.04.4-0ubuntu1 |
| 外壳 (45) | `yaru-theme-gnome-shell` | 23.10.0-0ubuntu2 |
| 外壳 (46) | `yaru-theme-gnome-shell` | 24.04.2-0ubuntu1 |
| 外壳 (47) | `yaru-theme-gnome-shell` | 24.10.4-0ubuntu1 |
| 外壳 (48) | `yaru-theme-gnome-shell` | 25.04.1-0ubuntu1 |
| 外壳 (49) | `yaru-theme-gnome-shell` | 25.10.3-0ubuntu1 |
| 外壳 (50) | `yaru-theme-gnome-shell` | 26.04.5.1ubuntu |
| 外壳 (51) | `yaru-theme-gnome-shell` | 26.10.3ubuntu |

归档来源：`archive.ubuntu.com` / `old-releases.ubuntu.com` 的 `pool/main/y/yaru-theme/`。

---

## 许可证

本仓库内容为**混合许可**，归属与逐目录对应关系见 [NOTICE.md](NOTICE.md)：

| 路径 | 许可证 |
|---|---|
| `gtk/`、`gnome-shell/`、`install.sh`、`uninstall.sh` | GPL-3.0-or-later － [LICENSE](LICENSE) |
| `icons/`（含 `cursors/`，即图标与光标） | **CC-BY-SA-4.0** － [LICENSES/CC-BY-SA-4.0.txt](LICENSES/CC-BY-SA-4.0.txt) |
| 外壳主题中源自 `gnome-shell-sass/_common.scss` 的部分 | LGPL-2.1 － [LICENSES/LGPL-2.1.txt](LICENSES/LGPL-2.1.txt) |

主题资源的著作权归上游 Yaru 项目（Canonical Ltd.、Red Hat, Inc.、Intel Corporation、
Sam Hewitt 等）所有，本仓库仅做提取整理、跨版本适配与安装脚本。
上游项目：<https://github.com/ubuntu/yaru>

> 仅在本机使用不承担额外义务；**再分发**时请遵守对应许可证，
> 尤其是图标/光标的 CC-BY-SA-4.0 要求署名与相同方式共享。
