# 快速开始指南

本指南帮助您快速配置 Byobu 以实现类似 Kaku 的功能，特别是显示当前路径。

## 1. 安装 Byobu

### Ubuntu/Debian
```bash
sudo apt update
sudo apt install byobu
```

### CentOS/RHEL
```bash
sudo yum install byobu
```

### macOS
```bash
brew install byobu
```

## 2. 配置 Byobu 使用 tmux

```bash
# 选择 tmux 作为后端
byobu-select-backend tmux

# 验证配置
byobu-select-backend
```

## 3. 应用配置

### 方法一：使用安装脚本（推荐）

```bash
cd ~/projects/byobu-kaku-config
./install.sh
```

### 方法二：手动复制配置文件

```bash
# 创建配置目录（如果不存在）
mkdir -p ~/.config/byobu

# 复制配置文件
cp ~/projects/byobu-kaku-config/.tmux.conf ~/.config/byobu/.tmux.conf
```

## 4. 启动 Byobu

```bash
byobu
```

## 5. 验证配置

### 5.1 检查配置是否加载

在 Byobu 中：
1. 按 `Ctrl + b` 然后 `:` 进入命令模式
2. 输入：`show-options -g automatic-rename-format`
3. 应该显示：`automatic-rename-format "#{b:pane_current_path}"`

### 5.2 测试路径显示

1. 创建新窗口（按 `F2`）
2. 导航到不同目录：
   ```bash
   cd /var/log
   cd /etc
   cd ~
   ```
3. 查看窗口标题是否显示目录名（如 `log`、`etc`、`home`）

### 5.3 测试快捷键

| 快捷键 | 功能 |
|--------|------|
| `Alt + 方向键` | 切换面板 |
| `Ctrl + PageUp/PageDown` | 切换窗口 |
| `Ctrl + b` 然后 `v` | 垂直分割面板 |
| `Ctrl + b` 然后 `s` | 水平分割面板 |
| `F5` | 重新加载配置 |
| `Ctrl + r` | 重新加载配置（自定义）

## 4. 启动 Byobu

```bash
# 启动 Byobu
byobu

# 或者在现有终端中启动
byobu-tmux
```

## 5. 验证配置

### 5.1 检查路径显示

1. 启动 Byobu
2. 导航到不同目录（如 `cd /var/log`）
3. 查看窗口标题是否显示当前目录名

### 5.2 测试快捷键

| 快捷键 | 功能 |
|--------|------|
| `Alt + 方向键` | 切换面板 |
| `Ctrl + PageUp/PageDown` | 切换窗口 |
| `v` | 垂直分割面板 |
| `s` | 水平分割面板 |
| `F5` | 重新加载配置 |

## 6. 故障排除

如果配置未生效，请查看 [故障排除指南](troubleshooting.md) 或运行：

```bash
cd ~/projects/byobu-kaku-config
./test-config.sh
```

## 7. 常用命令

### 7.1 Byobu 会话管理

```bash
# 启动新会话
byobu

# 附加到现有会话
byobu-tmux attach

# 列出所有会话
byobu-tmux list-sessions

# 断开当前会话（在 Byobu 中按 F6）
```

### 7.2 Tmux 命令（在 Byobu 中使用）

```bash
# 在 Byobu 中按 Ctrl + b 然后输入命令
# 创建新窗口：c
# 关闭窗口：&
# 列出窗口：w
# 重命名窗口：,
```

## 7. 故障排除

### 7.1 路径不显示

1. 检查是否使用 tmux backend：`byobu-select-backend`
2. 重新加载配置：按 `F5`
3. 检查 tmux 版本：`tmux -V`（需要 2.3+）

### 7.2 快捷键无效

1. 检查配置文件路径：`~/.config/byobu/.tmux.conf`
2. 重新加载配置：按 `F5`
3. 检查快捷键冲突

### 7.3 颜色显示问题

1. 检查终端是否支持真彩色
2. 调整颜色配置文件

## 8. 下一步

1. 阅读 [详细配置指南](byobu-config.md)
2. 了解 [Tmux 配置详解](tmux-config.md)
3. 查看 [Kaku 功能对比](kaku-comparison.md)
4. 自定义您的配置以适应工作流程

## 9. 常用工具推荐

### 9.1 智能目录跳转

```bash
# 安装 z 命令
git clone https://github.com/rupa/z.git ~/z
echo '. ~/z/z.sh' >> ~/.bashrc

# 或使用 zoxide（更现代）
cargo install zoxide
echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
```

### 9.2 美化提示符

```bash
# 安装 starship
curl -sS https://starship.rs/install.sh | sh
echo 'eval "$(starship init bash)"' >> ~/.bashrc
```

### 9.3 Git 集成工具

```bash
# 安装 lazygit（TUI Git 工具）
brew install lazygit  # macOS
sudo apt install lazygit  # Ubuntu/Debian

# 安装 tig（文本模式 Git 浏览器）
brew install tig
sudo apt install tig
```

## 10. 获取帮助

- Byobu 文档: https://www.byobu.org/
- Tmux 手册: `man tmux`
- Byobu 快捷键: 按 `F1` 查看帮助