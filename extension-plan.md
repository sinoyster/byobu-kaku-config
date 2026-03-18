# Byobu Kaku 配置扩展计划

本文档详细说明如何扩展 Byobu 配置以实现更多 Kaku 功能。

## 🎯 扩展目标

在现有基础上增加：
1. 主题切换系统（深色/浅色）
2. Git 集成增强
3. 智能跳转（zoxide）
4. 命令行工具集成

## 📁 文件结构扩展

```
~/projects/byobu-kaku-config/
├── .tmux.conf                 # 主配置文件（已存在）
├── color-dark.tmux           # 深色主题（新增）
├── color-light.tmux          # 浅色主题（新增）
├── theme-switch.sh           # 主题切换脚本（新增）
├── install-extended.sh       # 扩展安装脚本（新增）
└── tools-config.md           # 工具集成说明（新增）
```

## 🎨 1. 主题切换系统

### 1.1 创建深色主题配置

创建 `color-dark.tmux`：
```tmux
# 深色主题配置
set -g status-style bg=black,fg=white
set -g window-status-current-style bg=white,fg=black
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green
set -g message-style bg=black,fg=white
```

### 1.2 创建浅色主题配置

创建 `color-light.tmux`：
```tmux
# 浅色主题配置
set -g status-style bg=white,fg=black
set -g window-status-current-style bg=black,fg=white
set -g pane-border-style fg=black
set -g pane-active-border-style fg=blue
set -g message-style bg=white,fg=black
```

### 1.3 创建主题切换脚本

创建 `theme-switch.sh`：
```bash
#!/bin/bash
# 主题切换脚本

THEME_FILE="$HOME/.config/byobu/current-theme"

if [ "$1" = "dark" ]; then
    echo "dark" > "$THEME_FILE"
    cp ~/.config/byobu/color-dark.tmux ~/.config/byobu/color.tmux
    echo "切换到深色主题"
elif [ "$1" = "light" ]; then
    echo "light" > "$THEME_FILE"
    cp ~/.config/byobu/color-light.tmux ~/.config/byobu/color.tmux
    echo "切换到浅色主题"
elif [ "$1" = "toggle" ]; then
    CURRENT=$(cat "$THEME_FILE" 2>/dev/null || echo "dark")
    if [ "$CURRENT" = "dark" ]; then
        "$0" light
    else
        "$0" dark
    fi
else
    echo "用法: $0 [dark|light|toggle]"
    echo "当前主题: $(cat "$THEME_FILE" 2>/dev/null || echo 'dark')"
fi
```

### 1.4 在 .tmux.conf 中集成主题

在 `.tmux.conf` 中添加：
```tmux
# 加载颜色配置
source-file ~/.config/byobu/color.tmux

# 主题切换快捷键
bind-key T run-shell "~/.config/byobu/theme-switch.sh toggle"
```

## 🔧 2. Git 集成增强

### 2.1 状态栏 Git 显示

在 `.tmux.conf` 中添加：
```tmux
# 显示 Git 分支和状态
set -g status-right "#(cd #{pane_current_path} && git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'none') | %H:%M %d-%b"

# 或者使用更详细的 Git 状态
set -g status-right "#(cd #{pane_current_path} && git status --porcelain 2>/dev/null | wc -l | awk '{if($1>0) print \"*\"; else print \"\"}') #(cd #{pane_current_path} && git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'none') | %H:%M"
```

### 2.2 Lazygit 集成

添加 Lazygit 快捷键：
```tmux
# 打开 Lazygit
bind-key g run-shell "lazygit"
```

## 🧭 3. 智能跳转集成

### 3.1 安装 zoxide

在安装脚本中添加：
```bash
# 安装 zoxide（如果未安装）
if ! command -v zoxide &> /dev/null; then
    echo "安装 zoxide..."
    if command -v cargo &> /dev/null; then
        cargo install zoxide
    elif command -v brew &> /dev/null; then
        brew install zoxide
    elif command -v apt &> /dev/null; then
        # 需要先安装 rust
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
        cargo install zoxide
    fi
    
    # 添加到 shell 配置
    if [ -f ~/.bashrc ]; then
        echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
    fi
    if [ -f ~/.zshrc ]; then
        echo 'eval "$(zoxide init zsh)"' >> ~/.zshrc
    fi
fi
```

### 3.2 配置 zoxide 初始化

在 `.tmux.conf` 中添加：
```tmux
# zoxide 初始化（在 shell 中）
set -g default-shell "/bin/bash"
set -g default-command "exec bash -c 'eval \"$(zoxide init bash)\"; bash'"
```

## 🛠️ 4. 工具集成

### 4.1 Starship 提示符

安装 Starship：
```bash
curl -sS https://starship.rs/install.sh | sh
```

配置 Starship：
```bash
# 在 ~/.bashrc 或 ~/.zshrc 中添加
eval "$(starship init bash)"
```

### 4.2 Yazi 文件管理器

添加 Yazi 快捷键：
```tmux
# 打开 Yazi 文件管理器
bind-key y run-shell "yazi"
```

## 📦 5. 扩展安装脚本

创建 `install-extended.sh`：
```bash
#!/bin/bash
# 扩展安装脚本

set -e

echo "🚀 开始扩展安装..."

# 检查目录
if [ ! -f "README.md" ]; then
    echo "❌ 请在配置目录中运行此脚本"
    exit 1
fi

# 创建配置目录
mkdir -p ~/.config/byobu

# 复制主题文件
echo "📋 复制主题配置文件..."
cp color-dark.tmux ~/.config/byobu/
cp color-light.tmux ~/.config/byobu/

# 设置默认主题
if [ ! -f ~/.config/byobu/current-theme ]; then
    echo "dark" > ~/.config/byobu/current-theme
    cp color-dark.tmux ~/.config/byobu/color.tmux
fi

# 复制主配置
cp .tmux.conf ~/.config/byobu/.tmux.conf

# 安装 zoxide
echo "🔧 安装智能跳转工具..."
if ! command -v zoxide &> /dev/null; then
    if command -v cargo &> /dev/null; then
        cargo install zoxide
    elif command -v brew &> /dev/null; then
        brew install zoxide
    fi
fi

# 配置 zoxide
if [ -f ~/.bashrc ]; then
    if ! grep -q "zoxide init" ~/.bashrc; then
        echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
    fi
fi

echo "✅ 扩展安装完成！"
echo ""
echo "功能列表："
echo "  ✓ 深色/浅色主题切换"
echo "  ✓ Git 集成增强"
echo "  ✓ 智能跳转 (zoxide)"
echo ""
echo "快捷键："
echo "  T - 切换主题"
echo "  g - 打开 Lazygit"
echo "  y - 打开 Yazi"
```

## 📋 6. 文档更新

### 6.1 更新 README.md

添加扩展功能说明：
```markdown
## ✨ 扩展功能

### 主题切换
- 按 `T` 切换深色/浅色主题
- 支持自动保存当前主题

### Git 集成
- 状态栏显示当前 Git 分支
- 按 `g` 打开 Lazygit

### 智能跳转
- 使用 `z <目录>` 快速跳转
- 使用 `z -l` 列出常用目录

### 文件管理
- 按 `y` 打开 Yazi 文件管理器
```

### 6.2 创建 tools-config.md

创建工具集成说明文档。

## 🚀 实施步骤

### 阶段 1: 创建主题系统
1. 创建 `color-dark.tmux`
2. 创建 `color-light.tmux`
3. 创建 `theme-switch.sh`
4. 更新 `.tmux.conf`

### 阶段 2: Git 集成
1. 更新状态栏配置
2. 添加 Lazygit 快捷键
3. 测试 Git 显示

### 阶段 3: 智能跳转
1. 更新安装脚本
2. 添加 zoxide 安装
3. 配置 shell 初始化

### 阶段 4: 工具集成
1. 添加 Starship 配置
2. 添加 Yazi 快捷键
3. 更新文档

## 🧪 测试计划

### 功能测试
1. [ ] 主题切换功能
2. [ ] Git 分支显示
3. [ ] zoxide 跳转
4. [ ] Lazygit 启动
5. [ ] Yazi 启动

### 兼容性测试
1. [ ] Ubuntu/Debian
2. [ ] macOS
3. [ ] CentOS/RHEL

## 📝 注意事项

1. **zoxide 安装**：需要 Rust 环境，macOS 用户可使用 Homebrew
2. **主题切换**：需要重新加载 tmux 配置（按 F5）
3. **Git 集成**：需要在 Git 仓库中才能显示分支
4. **工具安装**：部分工具需要手动安装（如 Lazygit、Yazi）

## 🎯 总结

通过以上扩展，Byobu Kaku 配置将实现：
- ✅ 主题切换系统
- ✅ Git 集成增强
- ✅ 智能跳转功能
- ✅ 常用工具集成

这些功能将使 Byobu 更接近 Kaku 的使用体验，特别适合 Linux/macOS 用户。