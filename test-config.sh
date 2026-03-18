#!/bin/bash
# 测试 Byobu 配置是否生效

echo "🔍 测试 Byobu 配置..."

# 检查配置文件是否存在
if [ -f ~/.config/byobu/.tmux.conf ]; then
    echo "✅ 配置文件存在: ~/.config/byobu/.tmux.conf"
else
    echo "❌ 配置文件不存在"
    exit 1
fi

# 检查配置文件内容
echo ""
echo "📄 配置文件内容:"
cat ~/.config/byobu/.tmux.conf

echo ""
echo "🔍 检查关键配置:"

# 检查自动重命名格式
if grep -q "automatic-rename-format" ~/.config/byobu/.tmux.conf; then
    echo "✅ 自动重命名格式已配置"
else
    echo "❌ 自动重命名格式未配置"
fi

# 检查窗口状态格式
if grep -q "window-status-current-format" ~/.config/byobu/.tmux.conf; then
    echo "✅ 窗口状态格式已配置"
else
    echo "❌ 窗口状态格式未配置"
fi

# 检查鼠标支持
if grep -q "mouse on" ~/.config/byobu/.tmux.conf; then
    echo "✅ 鼠标支持已启用"
else
    echo "❌ 鼠标支持未启用"
fi

echo ""
echo "🔧 测试方法:"
echo "1. 启动 Byobu: byobu"
echo "2. 导航到不同目录: cd /var/log"
echo "3. 查看窗口标题是否显示目录名"
echo "4. 按 F5 重新加载配置"
echo "5. 测试快捷键: Alt + 方向键切换面板"

echo ""
echo "📖 如果配置未生效，请查看:"
echo "  - quickstart.md: 快速开始指南"
echo "  - byobu-config.md: 详细配置说明"