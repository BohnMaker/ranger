<p align="center">
  <h1 align="center">ranger</h1>
  <p align="center">我的 Ranger 配置文件 —— 面向 Colemak 键位的经典终端文件管理器</p>
</p>

> 如果你更看重**速度**与现代化的插件生态，可以看看我的另一个配置仓库：[Yazi 配置](https://github.com/BohnMaker/yazi)。

[Ranger](https://github.com/ranger/ranger) 是一款用 Python 编写的经典终端文件管理器，生态成熟、可扩展性强、配置简单透明，是我在 macOS 上稳定可靠的主力工具。

---

## 目录

- [特性](#特性)
- [安装](#安装)
- [目录结构](#目录结构)
- [键位速查](#键位速查)
- [打开方式（rifle.conf）](#打开方式rifleconf)
- [自定义命令（commands.py）](#自定义命令commandspy)
- [插件](#插件)
- [自定义](#自定义)
- [常见问题](#常见问题)
- [License](#license)

---

## 特性

- **终端内图片预览**：基于 iTerm2 图像协议，在终端里直接看图片（`preview_images_method iterm2`）。
- **Git 状态感知**：文件树中直接显示 git 增删改状态，`Enter` 一键切换（`vcs_aware`）。
- **丰富的预览脚本**：`scope.sh` 支持文本、图片、压缩包、PDF 等预览。
- **fzf 集成**：`<C-f>` 模糊查找文件并跳转。
- **一键压缩 / 解压**：基于 atool（`C` 压缩，`extracthere` 解压）。
- **可切换的打开方式**：图片默认用系统预览打开，按 `r` 可改用 Photoshop。
- **Colemak 键位适配**：`u`/`e` 上下、`n`/`i` 左右，全键盘流操作。

---

## 安装

### 1. 安装 Ranger 及依赖

```bash
brew install ranger atool fzf
# 可选：预览增强
brew install highlight w3m ffmpegthumbnailer poppler
```

> `scope.sh` 会按需调用 `highlight`、`ffmpegthumbnailer`、`pdftoppm` 等命令进行预览。

### 2. 获取本配置

```bash
git clone https://github.com/BohnMaker/ranger.git ~/.config/ranger
```

---

## 目录结构

```
~/.config/ranger/
├── rc.conf           # 主配置：设置项、按键映射、命令别名
├── rifle.conf        # 打开方式（文件执行器）配置
├── scope.sh          # 文件预览脚本
├── commands.py       # 自定义命令（Python）
├── forconda.sh       # conda 环境辅助脚本
├── colorschemes/     # 配色方案
└── plugins/          # 插件（devicons 图标）
```

| 文件 | 作用 |
|------|------|
| `rc.conf` | 全局设置（预览、排序、VCS 等）与所有按键绑定 |
| `rifle.conf` | 决定「用什么程序打开文件」，即打开方式的执行规则 |
| `scope.sh` | 生成预览内容（文本高亮、图片缩略图、PDF 等） |
| `commands.py` | 用 Python 扩展的自定义命令 |
| `plugins/` | ranger 插件，如 devicons 文件类型图标 |

---

## 键位速查

> 采用 Colemak 布局：`u`/`e` 上下，`n`/`i` 左右，`Enter` 进入/打开。

### 移动与导航

| 按键 | 功能 |
|------|------|
| `u` / `e`（或方向键） | 光标上 / 下移 |
| `U` / `E` | 上 / 下移 5 行 |
| `n` / `i` | 左移（父目录）/ 右移（进入） |
| `gg` / `G` | 跳到顶部 / 底部 |
| `Enter` | 进入目录 / 打开文件 / 切换 Git 状态显示 |
| `H` / `L` | 历史后退 / 前进 |
| `]` / `[` | 进入下一个 / 上一个父目录 |
| `R` | 刷新当前目录 |

### 快速跳转

| 按键 | 目标 | 按键 | 目标 |
|------|------|------|------|
| `gh` | `~` | `gfr` | `~/.config/ranger` |
| `gi` | `~/Github` | `gfn` | `~/.config/nvim` |
| `gD` | `~/Desktop` | `gfz` | `~/.config/zsh` |
| `gd` | `~/Downloads` | `gft` | `~/.config/tmux` |
| `gff` | `~/.config` | `gfl` | `~/.config/jesseduffield/lazygit` |
| `gfa` | `~/.config/alacritty` | `gF` | `~/.config` |
| `gs` | `~/scripts` | `go` | `~/OneDrive` |
| `gl` | `~/Lecture` | `gp` | `~/prog` |
| `gw` | `~/Pictures/wallpapers` | `gm` | `/run/media` |

### 选择与查找

| 按键 | 功能 |
|------|------|
| `<Space>` | 标记 / 取消标记 |
| `v` | 全选 / 取消全选 |
| `f` | 查找文件（scout） |
| `<C-f>` | fzf 模糊查找并跳转 |
| `/` | 搜索 |
| `=` / `-` | 下一个 / 上一个搜索结果 |

### 文件操作

| 按键 | 功能 |
|------|------|
| `r` | **选择打开方式（open_with）** |
| `V` | 用 nvim 编辑当前文件 |
| `T` | 新建空文件 |
| `M` | 新建目录并进入（mkcd） |
| `cw` | 重命名（多个标记文件时进入批量重命名） |
| `a` / `A` / `k` | 重命名（不同光标位置） |
| `y`,`y` | 复制文件 |
| `d`,`d` | 剪切文件 |
| `p`,`p` | 粘贴 |
| `pp` / `po` | 粘贴 / 覆盖粘贴 |
| `p`,`l` / `p`,`L` | 粘贴为软链接（绝对 / 相对） |
| `phl` | 粘贴为硬链接 |
| `C` | 压缩标记的文件（apack） |
| `df` | 用 colordiff 查看差异 |
| `du` / `dU` | 目录占用大小 / 按大小排序 |
| `cp` | pandoc 转 PDF |
| `ytv` / `yta` | youtube-dl 下载视频 / 音频 |
| `+` | 修改文件权限（chmod） |

### 显示与排序

| 按键 | 功能 |
|------|------|
| `mf` / `mi` / `mm` / `mp` / `ms` | 行信息：文件名 / 信息 / 修改时间 / 权限 / 大小+时间 |
| `os` / `oS` | 按大小正序 / 逆序 |
| `ob` / `oB` | 按名称正序 / 逆序 |
| `on` / `oN` | 按自然序正序 / 逆序 |
| `om` / `oM` | 按修改时间正序 / 逆序 |
| `oc` / `oC` | 按创建时间正序 / 逆序 |
| `oe` / `oE` | 按扩展名正序 / 逆序 |
| `oz` / `or` | 随机排序 / 切换正逆序 |
| `zc` | 折叠预览列 |
| `zh` | 显示 / 隐藏隐藏文件 |
| `zi` | 开关图片预览 |
| `zv` | 开关预览脚本 |

### 其它

| 按键 | 功能 |
|------|------|
| `;` / `:` | 打开命令输入行 |
| `S` | 启动新 shell |
| `<C-g>` | 打开 lazygit |
| `<C-n>` | 打开 lazynpm |
| `w` | 任务视图 |
| `dc` | 计算目录累计大小 |
| `` ` `` | 切换视图模式（miller 布局） |
| `q` / `Q` | 退出 / 强制退出 |

---

## 打开方式（rifle.conf）

Ranger 用 `rifle.conf` 决定「用什么程序打开文件」。语法为：

```
<条件1>, <条件2>, ... = <命令>
```

- 多个条件用 `,` 连接，全部满足才匹配；`!` 取反。
- 按**从上到下**顺序，**第一个匹配成功**的规则即默认打开方式（`Enter`）。
- `label <标签>` 给该方式命名，使 `r` 菜单可选择。
- `flag f` 后台运行，不阻塞 ranger。

### 常用条件

| 条件 | 含义 |
|------|------|
| `ext <正则>` | 匹配扩展名 |
| `mime <正则>` | 匹配 MIME 类型 |
| `name <正则>` | 匹配文件名 |
| `path <正则>` | 匹配完整路径 |
| `has <程序>` | 程序已安装（在 `$PATH` 中） |
| `X` | 有图形环境（`$DISPLAY` 非空） |
| `terminal` | 在终端中运行 |

### 图片打开方式

本配置在图片段落内置了默认「预览」与「Photoshop」两种方式：

```
mime ^image, has open, flag f, label preview    = open "$@"
mime ^image, has open, flag f, label photoshop  = open -a "Adobe Photoshop 2025" "$@"
```

- 第一条先匹配 → `Enter` 默认用系统预览（Preview）打开。
- 第二条带 `label photoshop` → 按 `r` 时菜单出现 `photoshop` 选项。

### 示例：用 Photoshop 打开图片

1. 光标停在图片上；
2. 按 `r`（`open_with`）；
3. 输入 `photoshop`（或菜单中的编号）回车。

> 想默认就用 Photoshop 打开？把 `photoshop` 那行移到 `preview` 那行**前面**即可（首条匹配生效）。

---

## 自定义命令（commands.py）

`commands.py` 用 Python 扩展 ranger 命令，可绑定到按键或通过 `:` 输入。

| 命令 | 绑定 | 作用 |
|------|------|------|
| `paste_as_root` | — | 以 root 权限粘贴（sudo mv/cp） |
| `toggleVCS` | `Enter` | 切换 Git 版本控制状态显示 |
| `mkcd` | `M` | 新建目录并进入 |
| `fzf_select` | `<C-f>` | 用 fzf 查找并跳转文件/目录 |
| `compress` | `C` | 压缩标记的文件（apack） |
| `extracthere` | — | 解压到当前目录（aunpack） |

---

## 插件

- `devicons` / `devicons_linemode`：为文件类型显示图标（`default_linemode devicons`）。

---

## 自定义

### 新增一种打开方式

以「用 VSCode 打开图片」为例，在 `rifle.conf` 图片段落后追加：

```
mime ^image, has code, flag f, label vscode = code "$@"
```

### 新增快捷键

在 `rc.conf` 中追加，例如把 `b` 绑定为打开计算器：

```
map b shell bc
```

改完按 `R` 刷新或重启 ranger 即生效。

---

## 常见问题

**Q1：图片预览不显示？**
本配置使用 iTerm2 图像协议，请确认在 **iTerm2** 终端中运行，且 `preview_images` 为 `true`。

**Q2：按 `r` 没看到 Photoshop？**
确认 `open -a "Adobe Photoshop 2025"` 能匹配你安装的版本（查看 `/Applications` 中的确切名称），并确认规则位于 `rifle.conf` 图片段落。

**Q3：为什么 feh / sxiv 等图片查看器不生效？**
这些规则带 `X` 条件（要求 `$DISPLAY` 非空），macOS 默认没有 DISPLAY。本配置特意加了基于 `open` 的 `preview` 规则兜底。

**Q4：如何验证 rifle 的打开规则？**
```bash
rifle -l /path/to/image.jpg   # 列出该文件命中的所有打开方式
```

---

## License

MIT
