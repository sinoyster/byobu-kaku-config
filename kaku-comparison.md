# Kaku 功能与 Byobu 对比

本文档对比 Kaku 和 Byobu 的功能，并说明如何在 Byobu 中实现类似功能。

## 1. 功能对比表

| 功能 | Kaku (WezTerm) | Byobu (Tmux) | 实现方式 |
|------|----------------|--------------|----------|
| 窗口显示路径 | ✅ 内置 | ⚠️ 需配置 | 配置 `automatic-rename-format` |
| 面板分割 | ✅ 内置 | ✅ 内置 | 绑定快捷键 |
| 鼠标支持 | ✅ 内置 | ✅ 内置 | `set -g mouse on` |
| 标签页导航 | ✅ 内置 | ✅ 内置 | F3/F4 或自定义快捷键 |
| 状态栏显示 | ✅ 内置 | ✅ 内置 | 配置状态栏格式 |
| 主题切换 | ✅ 内置 | ⚠️ 需配置 | 配置颜色文件 |
| 智能跳转 (z) | ✅ 内置 | ⚠️ 需安装 | 安装 z 或 zoxide |
| AI 辅助 | ✅ 内置 | ❌ 不支持 | 需外部工具 |

## 2. Kaku 特色功能在 Byobu 中的实现

### 2.1 窗口路径显示

**Kaku:** 自动在窗口标题显示当前目录

**Byobu 实现:**
```tmux
# ~/.config/byobu/.tmux.conf
set -g automatic-rename-format "#{b:pane_current_path}"
set -g status-interval 5
```

### 2.2 面板分割

**Kaku 快捷键:**
- `Cmd + D` - 垂直分割
- `Cmd + Shift + D` - 水平分割

**Byobu 实现:**
```tmux
# ~/.config/byobu/.tmux.conf
bind-key v split-window -h -c "#{pane_current_path}"  # 垂直分割
bind-key s split-window -v -c "#{pane_current_path}"  # 水平分割
```

### 2.3 面板导航

**Kaku 快捷键:**
- `Cmd + Opt + Arrows` - 切换面板

**Byobu 实现:**
```tmux
# ~/.config/byobu/.tmux.conf
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D
```

### 2.4 窗口导航

**Kaku 快捷键:**
- `Cmd + 1-9` - 切换到指定窗口
- `Cmd + Shift + [ ]` - 上一个/下一个窗口

**Byobu 实现:**
```tmux
# ~/.config/byobu/.tmux.conf
bind-key -n C-1 select-window -t:1
bind-key -n C-2 select-window -t:2
# ... 继续配置 3-9
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window
```

### 2.5 鼠标支持

**Kaku:** 内置鼠标支持

**Byobu 实现:**
```tmux
# ~/.config/byobu/.tmux.conf
set -g mouse on
set -g mouse-resize-pane on
set -g mouse-select-pane on
set -g mouse-select-window on
```

### 2.6 智能跳转 (z 命令)

**Kaku:** 内置 `z` 命令

**Byobu 实现:**
```bash
# 安装 z 命令
git clone https://github.com/rupa/z.git ~/z
echo '. ~//z/z.sh' >> ~/.bashrc

# 或使用 zoxide（更现代的替代品）
cargo install zoxide
echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
```

### 2.7 状态栏显示

**Kaku:** 内置状态栏，显示当前路径等信息

**Byobu 实现:**
```tmux
# ~/.config/byobu/.tmux.conf
set -g status-left '#{pane_current_path} '
set -g status-right '%H:%M %d-%b'
```

## 3. 快捷键映射表

| 功能 | Kaku 快捷键 | Byobu 快捷键 | 配置文件 |
|------|-------------|--------------|----------|
| 新建窗口 | `Cmd + N` | `F2` 或 `Ctrl + c` | 默认 |
| 新建标签页 | `Cmd + T` | `F2` | 默认 |
| 关闭窗口 | `Cmd + W` | `Ctrl + d` | 默认 |
| 垂直分割 | `Cmd + D` | `v`（自定义） | `.tmux.conf` |
| 水平分割 | `Cmd + Shift + D` | `s`（自定义） | `.tmux.conf` |
| 切换面板 | `Cmd + Opt + Arrows` | `Alt + Arrows`（自定义） | `.tmux.conf` |
| 窗口导航 | `Cmd + 1-9` | `Ctrl + 1-9`（自定义） | `.tmux.conf` |
| 重新加载 | - | `F5` | 默认 |

## 4. 配置示例

### 4.1 完整 Byobu 配置（类似 Kaku）

```tmux
# ~/.config/byobu/.tmux.conf

# 基础设置
set -g base-index 1
set -g pane-base-index 1
set -g status-interval 5

# 窗口标题显示当前目录
set -g automatic-rename on
set -g automatic-rename-format "#{b:pane_current_path}"

# 窗口状态格式
set -g window-status-format "#{window_index} #{b:pane_current_path}"
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"

# 状态栏显示当前路径
set -g status-left '#{pane_current_path} '
set -g status-right '%H:%M %d-%b'

# 鼠标支持
set -g mouse on

# 面板分割快捷键
bind-key v split-window -h -c "#{pane_current_path}"
bind-key s split-window -v -c "#{pane_current_path}"

# 面板导航快捷键
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D

# 窗口导航快捷键
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window

# 重新加载配置
bind-key r source-file ~/.config/byobu/.tmux.conf \; display-message "Config reloaded!"
```

### 4.2 颜色配置（类似 Kaku 主题）

```tmux
# ~/.config/byobu/color.tmux

# 状态栏颜色（深色主题）
set -g status-style bg=black,fg=white

# 当前窗口颜色
set -g window-status-current-style bg=white,fg=black

# 窗口边框颜色
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green

# 状态栏位置
set -g status-position bottom
```

## 5. 差异说明

### 5.1 架构差异

| 特性 | Kaku | Byobu |
|------|------|-------|
| 底层终端 | WezTerm | Tmux/Screen |
| 配置语言 | Lua | Tmux 命令 |
| 跨平台 | 仅 macOS | Linux/macOS |
| 启动速度 | 极快 | 快 |

### 5.2 功能差异

**Kaku 独有功能:**
- AI 辅助命令建议
- 内置 Starship、Lazygit、Yazi 集成
- macOS 原生集成
- WezTerm 配置兼容

**Byobu 独有功能:**
- 支持 screen 后端
- 更广泛的系统集成
- 更丰富的状态栏选项
- SSH 会话管理

## 6. 迁移建议

### 6.1 从 Kaku 迁移到 Byobu

1. **配置路径显示** - 按照本文档配置
2. **设置快捷键** - 映射熟悉的快捷键
3. **安装工具** - 安装 z、zoxide、starship 等
4. **配置主题** - 设置类似的颜色主题

### 6.2 保持工作流程

1. 使用相同的项目目录结构
2. 配置相似的快捷键映射
3. 安装相同的命令行工具
4. 设置相似的提示符（使用 starship）

## 7. 参考资源

- [Kaku GitHub](https://github.com/tw93/Kaku)
- [Byobu 文档](https://www.byobu.org/)
- [Tmux 手册](https://man7.org/linux/man-pages/man1/tmux.1.html)