# 归属与许可说明

本仓库**不是原创主题**，而是 Ubuntu 官方 **Yaru** 主题的提取、跨版本整理与再分发包。
所有主题资源的著作权归上游作者所有；本仓库的贡献仅在于打包整理、版本适配与安装脚本。

## 上游

- 项目主页：<https://github.com/ubuntu/yaru>
- 著作权：
  - 2017-2018 Canonical Ltd.
  - 2009-2015 Red Hat, Inc.
  - 2009 Intel Corporation
  - 2015 Руслан Ижбулатов &lt;lrn1986@gmail.com&gt;
  - 图标：2018 Sam Hewitt &lt;sam@snwh.org&gt;
- 来源包：`yaru-theme-gtk`、`yaru-theme-icon`、`yaru-theme-gnome-shell`
  （Ubuntu 26.04.5.1ubuntu 及 `archive.ubuntu.com` / `old-releases.ubuntu.com`
  中各历史版本，详见 README 的「来源与版本」表）

## 目录 → 许可证

本仓库内容为**混合许可**，按路径区分：

| 路径 | 许可证 | 全文 |
|---|---|---|
| `gtk/` | GPL-3.0-or-later | [LICENSE](LICENSE) |
| `gnome-shell/` | GPL-3.0-or-later | [LICENSE](LICENSE) |
| `icons/`（含 `icons/Yaru/cursors/`） | **CC-BY-SA-4.0** | [LICENSES/CC-BY-SA-4.0.txt](LICENSES/CC-BY-SA-4.0.txt) |
| 外壳主题中源自 `gnome-shell-sass/_common.scss` 的部分 | LGPL-2.1 | [LICENSES/LGPL-2.1.txt](LICENSES/LGPL-2.1.txt) |
| `install.sh`、`uninstall.sh` | GPL-3.0-or-later | [LICENSE](LICENSE) |
| `README.md`、`NOTICE.md` | 同上（文档随仓库） | [LICENSE](LICENSE) |

依据是上游 deb 包内的 `debian/copyright`（DEP-5 格式）：

```
Files: *                  → GPL-3.0+
Files: icons/*            → CC-BY-SA-4.0    (Copyright 2018, Sam Hewitt)
Files: .../gnome-shell-sass/_common.scss → LGPL-2.1
```

DEP-5 中**更具体的匹配优先**，因此 `icons/` 下按 CC-BY-SA-4.0 处理。

## 再分发须知

1. **图标与光标（CC-BY-SA-4.0）**：再分发必须保留署名，且基于其修改产生的
   衍生作品须以**相同许可证**发布。商用前请自行确认条款。
2. **GPL-3.0 部分**：再分发需附带完整许可证文本；修改后的二进制形式分发
   （如重新打包的 `.gresource`）还需提供对应源码获取方式。
3. **LGPL-2.1 部分**：允许与闭源程序链接，但需允许用户替换该库。
4. 若你只是**在本机使用**这套主题，上述条款都不构成负担——它们约束的是**再分发**行为。

## 免责

本仓库为社区整理产物，与 Canonical、Ubuntu 项目无隶属关系。
上游商标（Ubuntu、Yaru 及其 logo）不随本许可证授予。
