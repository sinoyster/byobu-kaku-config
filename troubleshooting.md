# 故障排除指南

本文档帮助您解决 Byobu 配置未生效的问题。

## 1. 常见问题

### 1.1 配置未生效

**症状：** 窗口标题仍然显示命令名称（如 `zsh`、`vim`），而不是当前目录。

**可能原因：**
1. 配置文件未正确加载
2. 系统配置覆盖了用户配置
3. Tmux 版本过低
4. 配置未重新加载

**解决方案：**

#### 步骤 1：检查配置文件

```bash
# 检查配置文件是否存在
ls -la ~/.config/byobu/.tmux.conf

# 检查配置文件内容
cat ~/.config/byobu/.tmux.conf
```

#### 步骤 2：检查 Tmux 版本

```bash
tmux -V
```

**要求：** Tmux 2.3 或更高版本

#### 步骤 3：重新加载配置

在 Byobu 会话中：
1. 按 `F5` 重新加载配置
2. 或按 `Ctrl + b` 然后 `:` 输入 `source-file ~/.config/byobu/.tmux.conf`

#### 步骤 4：检查配置是否加载

在 Byobu 会话中：
1. 按 `Ctrl + b` 然后 `:` 进入命令模式
2. 输入：`show-options -g automatic-rename-format`
3. 应该显示：`automatic-rename-format "#{b:pane_current_path}"`

### 1.2 快捷键无效

**症状：** Alt + 方向键无法切换面板。

**解决方案：**

#### 检查终端设置

1. 确保终端支持 Alt 键组合
2. 在终端设置中检查 Alt 键映射

#### 测试快捷键

在 Byobu 中：
1. 按 `Ctrl + b` 然后 `:` 进入命令模式
2. 输入：`list-keys`
3. 查找 M-Left、M-Right 等快捷键

### 1.3 鼠标支持无效

**症状：** 无法通过鼠标点击切换面板或调整大小。

**解决方案：**

#### 检查鼠标设置

在 Byobu 会话中：
1. 按 `Ctrl + b` 然后 `:` 进入命令模式
2. 输入：`show-options -g mouse`
3. 应该显示：`mouse on`

#### 启用鼠标支持

如果未启用，在 `~/.config/byobu/.tmux.conf` 中添加：
```tmux
set -g mouse on
```

## 2. 高级故障排除

### 2.1 检查配置加载顺序

Byobu 的配置加载顺序：
1. `/usr/share/byobu/profiles/tmux`（系统配置）
2. `~/.config/byobu/.tmux.conf`（用户配置）

用户配置应该覆盖系统配置，但有时系统配置会优先加载。

### 2.2 强制覆盖系统配置

如果系统配置覆盖了用户配置，可以使用以下方法：

#### 方法 1：使用 set-window-option

```tmux
set-window-option -g automatic-rename-format "#{b:pane_current_path}"
```

#### 方法 2：在配置文件末尾添加

将配置添加到 `~/.config/byobu/.tmux.conf` 的末尾：

```tmux
# 强制设置（在系统配置之后）
set-window-option -g automatic-rename-format "#{b:pane_current_path}"
set-window-option -g window-status-current-format "#{window_index} #{b:pane_current_path}*"
set-window-option -g window-status-format "#{window_index} #{b:pane_current_path}"
```

### 2.3 检查 Tmux 会话

#### 查看当前会话

```bash
# 在终端中（非 Byobu）
tmux list-sessions
```

#### 杀死所有 Tmux 会话

```bash
# 谨慎使用！会关闭所有 tmux 会话
tmux kill-server
```

#### 重新启动 Byobu

```bash
# 退出 Byobu（在 Byobu 中按 Ctrl + b 然后 d）
# 然后重新启动
byobu
```

## 3. 测试配置

### 3.1 启动测试会话

```bash
# 启动新的 Byobu 会话
byobu

# 或者启动测试会话
byobu-tmux new-session -s test
```

### 3.2 验证路径显示

1. 创建新窗口（按 `F2`）
2. 导航到不同目录：
   ```bash
   cd /var/log
   cd /etc
   cd ~
   ```
3. 查看窗口标题是否显示目录名

### 3.3 测试快捷键

| 快捷键 | 功能 | 测试方法 |
|--------|------|----------|
| `Alt + 方向键` | 切换面板 | 按 Alt + Left/Right/Up/Down |
| `Ctrl + PageUp/PageDown` | 切换窗口 | 按 Ctrl + PageUp/PageDown |
| `F5` | 重新加载配置 | 按 F5 |
| `Ctrl + b` 然后 `v` | 垂直分割 | 先按 Ctrl+b，然后按 v |
| `Ctrl + b` 然后 `s` | 水平分割 | 先按 Ctrl+b，然后按 s |

## 4. 日志和调试

### 4.1 查看 Tmux 日志

```bash
# 启动 Tmux 时启用日志
tmux -vv new-session

# 日志文件通常在 /tmp/tmux-*
```

### 4.2 检查 Tmux 选项

在 Byobu 会话中：
1. 按 `Ctrl + b` 然后 `:` 进入命令模式
2. 输入以下命令检查配置：

```tmux
# 检查自动重命名
show-options -g automatic-rename
show-options -g automatic-rename-format

# 检查窗口状态格式
show-options -gw window-status-format
show-options -gw window-status-current-format

# 检查鼠标设置
show-options -g mouse

# 列出所有绑定键
list-keys
```

## 5. 常见错误消息

### 5.1 "no server running"

**错误：** `no server running on /tmp/tmux-1001/default`

**原因：** 没有运行中的 Tmux 服务器

**解决：** 启动 Byobu：`byobu`

### 5.2 "bad option"

**错误：** `bad option: automatic-rename-format`

**原因：** Tmux 版本过低

**解决：** 升级 Tmux 到 2.3+ 版本

### 5.3 "not a valid option"

**错误：** `not a valid option: window-status-current-format`

**原因：** Tmux 版本过低

**解决：** 升级 Tmux 到 2.3+ 版本

## 6. 系统特定问题

### 6.1 Ubuntu/Debian

```bash
# 检查 Tmux 版本
tmux -V

# 如果版本过低，安装最新版本
sudo apt update
sudo apt install tmux
```

### 6.2 CentOS/RHEL

```bash
# 检查 Tmux 版本
tmux -V

# 如果版本过低，需要编译安装
# 参考：https://github.com/tmux/tmux/wiki/Installing
```

### 6.3 macOS

```bash
# 使用 Homebrew 安装最新 Tmux
brew install tmux

# 检查版本
tmux -V
```

## 7. 获取帮助

如果以上方法都无法解决问题：

1. 查看 Byobu 文档：https://www.byobu.org/
2. 查看 Tmux 文档：https://github.com/tmux/tmux/wiki
3. 在 GitHub 提交 Issue
4. 在 Stack Overflow 提问