# Byobu 配置详解

本文档详细说明 Byobu 的配置文件结构和如何配置显示当前路径功能。

## 1. Byobu 配置文件结构

### 1.1 配置文件位置

Byobu 的配置文件位于以下位置：

```
~/.config/byobu/          # 用户配置目录（XDG 标准）
~/.byobu/                 # 用户配置目录（传统位置）
/usr/share/byobu/         # 系统配置目录
```

### 1.2 主要配置文件

| 文件 | 描述 |
|------|------|
| `.tmux.conf` | Tmux 配置文件（主要配置） |
| `statusrc` | 状态栏显示配置 |
| `color.tmux` | 颜色配置 |
| `datetime.tmux` | 日期时间配置 |
| `keybindings.tmux` | 快捷键配置 |
| `profile.tmux` | 配置文件 |

## 2. Byobu 后端选择

### 2.1 查看当前后端

```bash
byobu-select-backend
```

### 2.2 切换到 tmux 后端

```bash
byobu-select-backend tmux
```

### 2.3 切换到 screen 后端

```bash
byobu-select-backend screen
```

**注意：** 本配置主要针对 tmux 后端。

## 3. 配置显示当前路径

### 3.1 创建用户配置文件

```bash
# 创建配置目录（如果不存在）
mkdir -p ~/.config/byobu

# 创建 tmux 配置文件
touch ~/.config/byobu/.tmux.conf
```

### 3.2 基础路径显示配置

将以下内容添加到 `~/.config/byobu/.tmux.conf`：

```tmux
# 启用自动重命名窗口
set -g automatic-rename on

# 设置窗口自动重命名格式（显示当前目录 basename）
set -g automatic-rename-format "#{b:pane_current_path}"

# 更新窗口状态格式
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"
set -g window-status-format "#{window_index} #{b:pane_current_path}"

# 设置状态栏更新间隔（秒）
set -g status-interval 5
```

### 3.3 高级路径显示配置

```tmux
# 替换家目录为 ~
set -g window-status-format "#{window_index} #{s|$HOME|~|:pane_current_path}"

# 限制路径长度
set -g window-status-format "#{window_index} #{=|-24|…;s|$HOME|~|:pane_current_path}"

# 在状态栏显示当前路径
set -g status-left '#{pane_current_path} '
```

## 4. 快捷键配置

### 4.1 基础快捷键

Byobu 默认使用功能键（F1-F12）作为快捷键：

| 快捷键 | 功能 |
|--------|------|
| F2 | 新建窗口 |
| F3/F4 | 上一个/下一个窗口 |
| F6 | 断开/重连会话 |
| F7 | 历史滚动 |
| F8 | 重命名窗口 |
| F9 | 配置菜单 |
| F12 | 锁定屏幕 |

### 4.2 自定义快捷键

在 `~/.config/byobu/.tmux.conf` 中添加：

```tmux
# 分割面板（垂直/水平）
bind-key v split-window -h -c "#{pane_current_path}"
bind-key s split-window -v -c "#{pane_current_path}"

# 面板导航
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D

# 窗口导航
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window

# 重新加载配置
bind-key r source-file ~/.config/byobu/.tmux.conf \; display-message "Config reloaded!"
```

## 5. 状态栏配置

### 5.1 查看状态栏配置

```bash
# 查看当前状态栏配置
cat ~/.config/byobu/status

# 查看状态栏脚本
ls /usr/share/byobu/status/
```

### 5.2 自定义状态栏显示

编辑 `~/.config/byobu/status`：

```bash
# Tmux 状态栏左侧显示内容
tmux_left="logo #distro release #arch session"

# Tmux 状态栏右侧显示内容
tmux_right="#network #disk_io #custom #entropy raid reboot_required updates_available #apport #services #mail #users uptime #fan_speed #cpu_temp #battery #wifi_quality #processes #packages load_average cpu_count cpu_freq memory #swap disk #whoami #hostname #ip_address #time_utc date time"
```

### 5.3 添加自定义状态项

创建自定义状态脚本：

```bash
# 创建自定义状态脚本目录
mkdir -p ~/.config/byobu/status

# 创建自定义状态脚本
cat > ~/.config/byobu/status/custom << 'EOF'
#!/bin/bash
# 自定义状态显示：当前路径
echo "$(pwd)"
EOF

chmod +x ~/.config/byobu/status/custom
```

## 6. 颜色配置

### 6.1 查看颜色配置

```bash
cat ~/.config/byobu/color.tmux
```

### 6.2 自定义颜色

编辑 `~/.config/byobu/color.tmux`：

```tmux
# 状态栏颜色
set -g status-style bg=black,fg=white

# 当前窗口颜色
set -g window-status-current-style bg=white,fg=black

# 窗口边框颜色
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green
```

## 7. 配置生效

### 7.1 重新加载配置

在 Byobu 会话中：

1. 按 `F5` 重新加载配置
2. 或按 `Ctrl + r`（如果配置了该快捷键）
3. 或退出并重新启动 Byobu

### 7.2 验证配置

```bash
# 检查 tmux 配置是否加载
tmux show-options -g | grep automatic-rename

# 检查窗口状态格式
tmux show-options -gw window-status-format
```

## 8. 故障排除

### 8.1 配置不生效

1. 检查配置文件路径是否正确
2. 确认使用的是 tmux backend
3. 重新加载配置或重启 Byobu

### 8.2 快捷键冲突

1. 检查系统快捷键是否冲突
2. 在 `~/.config/byobu/.tmux.conf` 中自定义快捷键

### 8.3 颜色显示问题

1. 检查终端是否支持真彩色
2. 调整颜色配置

## 9. 参考链接

- [Byobu 官方文档](https://www.byobu.org/)
- [Byobu GitHub](https://github.com/dustinkirkland/byobu)
- [Tmux 手册页](https://man7.org/linux/man-pages/man1/tmux.1.html)