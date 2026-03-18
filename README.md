# Byobu 配置类似 Kaku 功能的项目

这个项目提供了将 Byobu 配置成类似 [Kaku](https://github.com/tw93/Kaku) 功能的完整方案，主要实现在各个 buffer/windows 中显示当前路径。

## 🎯 项目目标

[Kaku](https://github.com/tw93/Kaku) 是一个基于 WezTerm 的终端，专为 AI 编码设计，具有以下特点：
- 零配置启动
- 主题感知（自动切换深色/浅色模式）
- 内置智能工具（z、Starship、Lazygit、Yazi 等）
- 快速轻量

本项目提供 Byobu 的配置方案，实现在 Byobu 的终端模拟器（tmux backend）中显示当前工作目录路径的功能，并模拟 Kaku 的交互体验。

## 🚀 快速开始

### 1. 安装 Byobu

```bash
# Ubuntu/Debian
sudo apt install byobu

# CentOS/RHEL
sudo yum install byobu

# macOS
brew install byobu
```

### 2. 配置 Byobu 使用 tmux 后端

```bash
byobu-select-backend tmux
```

### 3. 应用配置

```bash
# 运行安装脚本
cd ~/projects/byobu-kaku-config
./install.sh
```

或者手动复制配置文件：

```bash
cp .tmux.conf ~/.config/byobu/.tmux.conf
```

### 4. 启动 Byobu 并测试

```bash
byobu
```

在 Byobu 中：
- 导航到不同目录：`cd /var/log`、`cd /etc`
- 查看窗口标题是否显示目录名
- 按 `F5` 重新加载配置

## 快速开始

### 1. 安装 Byobu

```bash
# Ubuntu/Debian
sudo apt install byobu

# CentOS/RHEL
sudo yum install byobu

# macOS
brew install byobu
```

### 2. 配置 Byobu 使用 tmux 后端

```bash
byobu-select-backend tmux
```

### 3. 应用配置

将以下配置添加到 `~/.config/byobu/.tmux.conf`：

```tmux
# 显示当前目录在窗口标题中
set-option -g automatic-rename-format "#{b:pane_current_path}"

# 更新窗口状态格式
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"
set -g window-status-format "#{window_index} #{b:pane_current_path}"

# 每5秒刷新状态
set -g status-interval 5

# 启用鼠标支持
set -g mouse on

# 设置窗口索引从1开始
set -g base-index 1
set -g pane-base-index 1

# 更好的窗口分割快捷键（类似 Kaku）
bind-key v split-window -h -c "#{pane_current_path}"
bind-key s split-window -v -c "#{pane_current_path}"

# 窗口切换快捷键
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window
```

## ✨ 主要功能

### 窗口路径显示
- ✅ 窗口标题自动显示当前目录名称
- ✅ 状态栏显示当前完整路径（可选）
- ✅ 支持路径格式化（替换 ~、限制长度等）

### 交互功能（类似 Kaku）
- ✅ 面板分割快捷键（v: 垂直, s: 水平）
- ✅ 面板导航（Alt + 方向键）
- ✅ 窗口导航（Ctrl + PageUp/PageDown、Ctrl + 1-9）
- ✅ 鼠标支持（点击、拖动、滚轮）

### 配置管理
- ✅ 自动重载配置（Ctrl + r）
- ✅ 备份现有配置
- ✅ 一键安装脚本

### 扩展功能（扩展安装）
- ✅ 主题切换系统（深色/浅色）
- ✅ Git 集成增强（状态栏显示分支）
- ✅ 智能跳转（zoxide 集成）
- ✅ 工具集成快捷键（Lazygit、Yazi）

## 🚀 扩展安装

使用扩展安装脚本安装更多功能：

```bash
cd ~/projects/byobu-kaku-config
./install-extended.sh
```

扩展功能包括：
- 🎨 深色/浅色主题切换（按 `T` 键）
- 🔧 Git 集成（状态栏显示当前分支）
- 🧭 智能跳转（使用 `z <目录>` 快速跳转）
- 🛠️ 工具集成快捷键（`g` - Lazygit, `y` - Yazi）

## 📖 文档结构

```
~/projects/byobu-kaku-config/
├── README.md                  # 项目概述和快速开始（本文件）
├── quickstart.md              # 5分钟快速开始指南
├── byobu-config.md            # Byobu 详细配置说明
├── tmux-config.md             # Tmux 配置详解
├── kaku-comparison.md         # Kaku 功能对比
├── kaku-features-analysis.md  # Kaku 功能分析
├── extension-plan.md          # 扩展计划说明
├── troubleshooting.md         # 故障排除指南
├── .tmux.conf                 # 主配置文件（可直接使用）
├── color-dark.tmux            # 深色主题配置
├── color-light.tmux           # 浅色主题配置
├── theme-switch.sh            # 主题切换脚本
├── install.sh                 # 自动安装脚本
├── install-extended.sh        # 扩展安装脚本
├── test-config.sh             # 配置测试脚本
├── LICENSE                    # 许可证
└── .gitignore                 # Git 忽略文件
```

## 🔧 快捷键映射

### 基础快捷键
| 功能 | Kaku 快捷键 | Byobu 快捷键 |
|------|-------------|--------------|
| 新建窗口 | `Cmd + N` | `F2` |
| 关闭窗口 | `Cmd + W` | `Ctrl + d` 或 `x` |
| 垂直分割 | `Cmd + D` | `Ctrl + b` 然后 `v` |
| 水平分割 | `Cmd + Shift + D` | `Ctrl + b` 然后 `s` |
| 切换面板 | `Cmd + Opt + Arrows` | `Alt + 方向键` |
| 窗口导航 | `Cmd + 1-9` | `Ctrl + 1-9` |
| 重新加载 | - | `F5` 或 `Ctrl + r` |

### 扩展功能快捷键
| 功能 | Kaku 快捷键 | Byobu 快捷键 | 说明 |
|------|-------------|--------------|------|
| 主题切换 | - | `T` | 切换深色/浅色主题 |
| Git 集成 | - | 状态栏显示 | 自动显示当前分支 |
| 智能跳转 | `z <dir>` | 需要 zoxide | `z <目录>` 快速跳转 |
| Lazygit | `Cmd + Shift + G` | `g` | 打开 Lazygit |
| Yazi | `Cmd + Shift + Y` | `y` | 打开 Yazi 文件管理器 |

## 📚 详细配置说明

### 1. 窗口标题显示当前路径

#### 基础配置（已包含在 .tmux.conf 中）

```tmux
# 自动重命名窗口为当前目录的 basename
set -g automatic-rename-format "#{b:pane_current_path}"

# 或者显示完整路径
set -g automatic-rename-format "#{pane_current_path}"
```

#### 配置说明

- `#{b:pane_current_path}` - 获取路径的 basename（最后一部分）
  - 例如：`/home/user/project` 显示为 `project`
- `#{pane_current_path}` - 显示完整路径
- `#{d:pane_current_path}` - 显示父目录路径

#### 自定义窗口状态格式

```tmux
# 当前窗口显示：索引 目录名*
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"

# 其他窗口显示：索引 目录名
set -g window-status-format "#{window_index} #{b:pane_current_path}"
```

#### 高级路径格式化

```tmux
# 显示目录名，将 $HOME 替换为 ~
set -g window-status-format "#{window_index} #{s|$HOME|~|;s|.*/||:pane_current_path}"

# 显示目录名，限制长度并用省略号
set -g window-status-format "#{window_index} #{=|-24|…;s|$HOME|~|:pane_current_path}"

# 在状态栏显示当前路径
set -g status-left '#{pane_current_path} '
```

### 2. 类似 Kaku 的交互功能

#### 窗口和面板管理

```tmux
# 分割面板（垂直/水平）
bind-key v split-window -h -c "#{pane_current_path}"  # 垂直分割
bind-key s split-window -v -c "#{pane_current_path}"  # 水平分割

# 关闭面板
bind-key x kill-pane

# 重新加载配置
bind-key r source-file ~/.config/byobu/.tmux.conf \; display-message "Config reloaded!"

# 面板导航
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D

# 窗口导航
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window
```

#### 鼠标支持

```tmux
# 启用鼠标支持
set -g mouse on

# 鼠标拖动调整面板大小
set -g mouse-resize-pane on

# 鼠标点击选择面板
set -g mouse-select-pane on

# 鼠标点击选择窗口
set -g mouse-select-window on
```

### 3. 主题和外观配置

```tmux
# 状态栏颜色
set -g status-style bg=black,fg=white

# 当前窗口颜色
set -g window-status-current-style bg=white,fg=black

# 窗口边框颜色
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green

# 状态栏位置
set -g status-position bottom

# 状态栏更新间隔
set -g status-interval 5
```



## 配置文件结构

```
~/.config/byobu/
├── .tmux.conf          # 主要 tmux 配置文件
├── statusrc            # 状态栏配置
├── color.tmux          # 颜色配置
├── datetime.tmux       # 时间日期配置
├── keybindings.tmux    # 快捷键配置
└── profile.tmux        # 配置文件
```

## 高级功能

### 1. 智能目录导航（类似 Kaku 的 z 命令）

安装 `z` 命令实现智能目录跳转：

```bash
# 安装 z
git clone https://github.com/rupa/z.git ~/z
echo '. ~/z/z.sh' >> ~/.bashrc

# 或者使用更现代的替代品
brew install zoxide  # macOS
cargo install zoxide  # 其他平台
```

### 2. Git 集成

```tmux
# 在状态栏显示 git 分支（需要安装 git）
set -g status-right "#(git branch --show-current 2>/dev/null) | %H:%M %d-%b"
```

### 3. 会话管理

```tmux
# 保存会话
bind-key S command-prompt -p "Save session as:" "run-shell 'tmux save-session ~/tmux-sessions/%1'"

# 加载会话
bind-key L command-prompt -p "Load session:" "run-shell 'tmux source-file ~/tmux-sessions/%1'"
```

## 故障排除

### 1. 路径不显示或显示错误

- 确保使用 tmux backend：`byobu-select-backend tmux`
- 检查 tmux 版本：`tmux -V`（需要 2.3+ 版本）
- 重新加载配置：按 `F5` 或 `Ctrl + r`

### 2. 快捷键冲突

- 检查系统快捷键是否冲突
- 在 `~/.config/byobu/.tmux.conf` 中自定义快捷键

### 3. 颜色显示不正确

- 检查终端是否支持真彩色
- 在 `~/.config/byobu/color.tmux` 中调整颜色

## 参考资源

- [Kaku GitHub 项目](https://github.com/tw93/Kaku)
- [Tmux 官方文档](https://github.com/tmux/tmux/wiki)
- [Byobu 官方文档](https://www.byobu.org/)
- [Tmux 格式变量文档](https://github.com/tmux/tmux/wiki/Formats)

## 许可证

MIT License

## 贡献

欢迎提交 Issue 和 Pull Request！