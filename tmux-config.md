# Tmux 配置详解

本文档详细说明如何在 Tmux 中配置显示当前路径的功能。

## 1. 基础路径显示配置

### 1.1 自动重命名窗口

```tmux
# 使用当前目录的 basename 作为窗口名
set-option -g automatic-rename-format "#{b:pane_current_path}"

# 使用完整路径作为窗口名
set-option -g automatic-rename-format "#{pane_current_path}"
```

### 1.2 窗口状态格式

```tmux
# 当前窗口格式
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"

# 其他窗口格式
set -g window-status-format "#{window_index} #{b:pane_current_path}"
```

## 2. 高级路径格式化

### 2.1 替换家目录为 ~

```tmux
# 替换 $HOME 为 ~
set -g window-status-format "#{window_index} #{s|$HOME|~|:pane_current_path}"
```

### 2.2 只显示目录名（basename）

```tmux
# 使用 b: 前缀获取 basename
set -g window-status-format "#{window_index} #{b:pane_current_path}"
```

### 2.3 限制路径长度

```tmux
# 限制显示长度为 24 字符，用省略号
set -g window-status-format "#{window_index} #{=|-24|…;s|$HOME|~|:pane_current_path}"
```

### 2.4 复杂格式组合

```tmux
# 显示目录名，替换 ~，只显示最后一部分
set -g window-status-format "#{window_index} #{s|$HOME|~|;s|.*/||:pane_current_path}"
```

## 3. 状态栏路径显示

### 3.1 在状态栏左侧显示路径

```tmux
# 显示当前路径
set -g status-left '#{pane_current_path} '

# 限制长度
set -g status-left '#{=|-30|…;pane_current_path} '
```

### 3.2 在状态栏右侧显示路径

```tmux
# 显示当前路径和时间
set -g status-right '#{pane_current_path} | %H:%M %d-%b'
```

## 4. Format 变量详解

### 4.1 路径相关变量

| 变量 | 描述 |
|------|------|
| `#{pane_current_path}` | 当前面板的当前工作目录 |
| `#{b:pane_current_path}` | 当前面板目录的 basename |
| `#{d:pane_current_path}` | 当前面板目录的 dirname |
| `#{pane_title}` | 面板标题 |

### 4.2 窗口相关变量

| 变量 | 描述 |
|------|------|
| `#{window_index}` | 窗口索引（从 0 开始） |
| `#{window_name}` | 窗口名称 |
| `#{window_panes}` | 窗口中面板数量 |
| `#{window_active}` | 是否为活动窗口 |

### 4.3 面板相关变量

| 变量 | 描述 |
|------|------|
| `#{pane_index}` | 面板索引 |
| `#{pane_current_command}` | 当前运行的命令 |
| `#{pane_pid}` | 面板进程 ID |

## 5. 配置示例

### 5.1 完整配置示例

```tmux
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

# 颜色配置
set -g status-style bg=black,fg=white
set -g window-status-current-style bg=white,fg=black
```

### 5.2 简化配置示例

```tmux
# 最简单的路径显示配置
set -g automatic-rename-format "#{b:pane_current_path}"
set -g status-interval 5
```

## 6. 常见问题

### 6.1 路径不更新

- 增加 `status-interval` 值（默认 15 秒）
- 确保 tmux 版本 >= 2.3

### 6.2 路径显示不正确

- 检查是否启用了自动重命名：`set -g automatic-rename on`
- 确保路径变量正确：`#{pane_current_path}`

### 6.3 特殊字符显示问题

- 使用引号包裹路径变量
- 避免在格式字符串中使用特殊字符

## 7. 参考链接

- [Tmux Formats 文档](https://github.com/tmux/tmux/wiki/Formats)
- [Tmux Manual](https://man7.org/linux/man-pages/man1/tmux.1.html)