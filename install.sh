#!/bin/bash
# Byobu Kaku 配置安装脚本
# 该脚本自动配置 Byobu 以实现类似 Kaku 的功能

set -e  # 遇到错误立即退出

echo "🚀 开始配置 Byobu 以实现类似 Kaku 的功能..."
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

# 复制配置文件
echo "📋 复制配置文件..."
cp .tmux.conf ~/.config/byobu/.tmux.conf
echo "✅ 配置文件复制完成"
echo ""

# 设置 Byobu 使用 tmux 后端
echo "🔧 配置 Byobu 使用 tmux 后端..."
byobu-select-backend tmux
echo "✅ Tmux 后端配置完成"
echo ""

# 显示配置说明
echo "📝 配置说明:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "主要功能："
echo "  ✓ 窗口标题显示当前目录路径"
echo "  ✓ 面板分割快捷键（v: 垂直, s: 水平）"
echo "  ✓ 面板导航（Alt + 方向键）"
echo "  ✓ 窗口导航（Ctrl + PageUp/PageDown）"
echo "  ✓ 鼠标支持"
echo "  ✓ 自动重载配置（Ctrl + r）"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# 启动 Byobu
echo "🚀 启动 Byobu..."
echo ""
echo "🎯 配置完成！"
echo ""
echo "下一步："
echo "  1. 启动 Byobu: byobu"
echo "  2. 测试路径显示：cd 到不同目录，查看窗口标题"
echo "  3. 测试快捷键：Alt + 方向键切换面板"
echo "  4. 按 F5 重新加载配置"
echo ""
echo "如果配置未生效，请运行："
echo "  cd ~/projects/byobu-kaku-config"
echo "  ./test-config.sh"
echo ""
echo "更多信息请查看："
echo "  - quickstart.md: 快速开始指南"
echo "  - troubleshooting.md: 故障排除指南"
echo ""
echo "📖 更多信息请查看："
echo "  - README.md: 项目概述"
echo "  - quickstart.md: 快速开始指南"
echo "  - byobu-config.md: 详细配置说明"
echo "  - tmux-config.md: Tmux 配置详解"
echo "  - kaku-comparison.md: Kaku 功能对比"
echo ""
echo "欢迎使用 Byobu Kaku 配置！"