#!/bin/bash
# Byobu Kaku 扩展安装脚本
# 安装主题系统、Git 集成和工具集成

set -e

echo "🚀 开始 Byobu Kaku 扩展安装..."
echo ""

# 检查是否在正确的目录
if [ ! -f "README.md" ]; then
    echo "❌ 请在配置目录中运行此脚本"
    exit 1
fi

# 检查 Byobu 是否已安装
if ! command -v byobu &> /dev/null; then
    echo "❌ Byobu 未安装"
    echo "请先安装 Byobu:"
    echo "  Ubuntu/Debian: sudo apt install byobu"
    echo "  CentOS/RHEL: sudo yum install byobu"
    echo "  macOS: brew install byobu"
    exit 1
fi

# 检查 tmux 是否已安装
if ! command -v tmux &> /dev/null; then
    echo "❌ Tmux 未安装"
    echo "请先安装 tmux"
    exit 1
fi

echo "✅ 检查通过：Byobu 和 Tmux 已安装"
echo ""

# 创建配置目录
echo "📁 创建配置目录..."
mkdir -p ~/.config/byobu
echo "✅ 配置目录创建完成"
echo ""

# 备份现有配置
if [ -f ~/.config/byobu/.tmux.conf ]; then
    BACKUP_FILE="$HOME/.config/byobu/.tmux.conf.backup.$(date +%Y%m%d_%H%M%S)"
    echo "📦 备份现有配置到: $BACKUP_FILE"
    cp ~/.config/byobu/.tmux.conf "$BACKUP_FILE"
    echo "✅ 备份完成"
    echo ""
fi

# 复制主题配置文件
echo "📋 复制主题配置文件..."
cp color-dark.tmux ~/.config/byobu/
cp color-light.tmux ~/.config/byobu/
echo "✅ 主题配置文件复制完成"
echo ""

# 复制主题切换脚本
echo "🔧 复制主题切换脚本..."
cp theme-switch.sh ~/.config/byobu/
chmod +x ~/.config/byobu/theme-switch.sh
echo "✅ 主题切换脚本复制完成"
echo ""

# 设置默认主题
if [ ! -f ~/.config/byobu/current-theme ]; then
    echo "🎨 设置默认主题为深色..."
    echo "dark" > ~/.config/byobu/current-theme
    cp ~/.config/byobu/color-dark.tmux ~/.config/byobu/color.tmux
    echo "✅ 默认主题设置完成"
    echo ""
fi

# 复制主配置文件
echo "📋 复制主配置文件..."
cp .tmux.conf ~/.config/byobu/.tmux.conf
echo "✅ 主配置文件复制完成"
echo ""

# 设置 Byobu 使用 tmux 后端
echo "🔧 配置 Byobu 使用 tmux 后端..."
byobu-select-backend tmux
echo "✅ Tmux 后端配置完成"
echo ""

# 安装智能跳转工具 (zoxide)
echo "🧭 安装智能跳转工具 (zoxide)..."
if ! command -v zoxide &> /dev/null; then
    echo "zoxide 未安装，尝试安装..."

    if command -v cargo &> /dev/null; then
        echo "使用 cargo 安装 zoxide..."
        cargo install zoxide
    elif command -v brew &> /dev/null; then
        echo "使用 Homebrew 安装 zoxide..."
        brew install zoxide
    elif command -v apt &> /dev/null; then
        echo "检测到 Debian/Ubuntu 系统"
        echo "请先安装 Rust:"
        echo "  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
        echo "然后运行: cargo install zoxide"
    else
        echo "⚠️  无法自动安装 zoxide，请手动安装:"
        echo "  macOS: brew install zoxide"
        echo "  Linux: curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash"
    fi
else
    echo "✅ zoxide 已安装"
fi

# 配置 zoxide shell 初始化
echo "🔧 配置 zoxide shell 初始化..."
if [ -f ~/.bashrc ]; then
    if ! grep -q "zoxide init" ~/.bashrc; then
        echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
        echo "✅ 已添加 zoxide 初始化到 ~/.bashrc"
    else
        echo "✅ zoxide 初始化已在 ~/.bashrc 中"
    fi
fi

if [ -f ~/.zshrc ]; then
    if ! grep -q "zoxide init" ~/.zshrc; then
        echo 'eval "$(zoxide init zsh)"' >> ~/.zshrc
        echo "✅ 已添加 zoxide 初始化到 ~/.zshrc"
    else
        echo "✅ zoxide 初始化已在 ~/.zshrc 中"
    fi
fi

echo ""
echo "📝 配置说明:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "主要功能："
echo "  ✓ 深色/浅色主题切换"
echo "  ✓ 窗口标题显示当前目录路径"
echo "  ✓ Git 集成（状态栏显示分支）"
echo "  ✓ 智能跳转 (zoxide)"
echo "  ✓ 面板分割快捷键（v: 垂直, s: 水平）"
echo "  ✓ 面板导航（Alt + 方向键）"
echo "  ✓ 窗口导航（Ctrl + PageUp/PageDown）"
echo "  ✓ 鼠标支持"
echo "  ✓ 自动重载配置（Ctrl + r）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# 显示工具安装说明
echo "🛠️  可选工具安装："
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "1. Lazygit (Git TUI):"
echo "   macOS: brew install lazygit"
echo "   Linux: https://github.com/jesseduffield/lazygit#installation"
echo ""
echo "2. Yazi (文件管理器):"
echo "   macOS: brew install yazi"
echo "   Linux: cargo install yazi"
echo ""
echo "3. Starship (提示符):"
echo "   curl -sS https://starship.rs/install.sh | sh"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# 启动 Byobu
echo "🚀 启动 Byobu..."
echo ""
echo "🎯 扩展安装完成！"
echo ""
echo "下一步："
echo "  1. 重新加载 shell: source ~/.bashrc (或重启终端)"
echo "  2. 启动 Byobu: byobu"
echo "  3. 测试主题切换：按 T 切换深色/浅色主题"
echo "  4. 测试路径显示：cd 到不同目录，查看窗口标题"
echo "  5. 测试 Git 集成：进入 Git 仓库，查看状态栏分支显示"
echo "  6. 测试快捷键：Alt + 方向键切换面板"
echo "  7. 按 F5 重新加载配置"
echo ""
echo "如果配置未生效，请运行："
echo "  cd ~/projects/byobu-kaku-config"
echo "  ./test-config.sh"
echo ""
echo "更多信息请查看："
echo "  - extension-plan.md: 扩展计划说明"
echo "  - kaku-features-analysis.md: Kaku 功能分析"
echo ""
echo "欢迎使用 Byobu Kaku 扩展配置！"