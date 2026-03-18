#!/bin/bash
# 验证 Byobu 配置是否正确应用

echo "🔍 验证 Byobu Kaku 配置..."
echo ""

# 检查配置文件是否存在
if [ -f ~/.config/byobu/.tmux.conf ]; then
    echo "✅ 配置文件存在: ~/.config/byobu/.tmux.conf"
else
    echo "❌ 配置文件不存在"
    exit 1
fi

# 检查关键配置项
echo ""
echo "📋 检查关键配置项:"

# 检查自动重命名格式
if grep -q "automatic-rename-format" ~/.config/byobu/.tmux.conf; then
    echo "✅ 自动重命名格式已配置"
    grep "automatic-rename-format" ~/.config/byobu/.tmux.conf | head -1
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

# 检查面板分割快捷键
if grep -q "split-window" ~/.config/byobu/.tmux.conf; then
    echo "✅ 面板分割快捷键已配置"
else
    echo "❌ 面板分割快捷键未配置"
fi

# 检查面板导航快捷键
if grep -q "select-pane" ~/.config/byobu/.tmux.conf; then
    echo "✅ 面板导航快捷键已配置"
else
    echo "❌ 面板导航快捷键未配置"
fi

echo ""
echo "🔧 测试方法:"
echo "1. 启动 Byobu: byobu"
echo "2. 导航到不同目录: cd /var/log, cd /etc, cd ~"
echo "3. 查看窗口标题是否显示目录名"
echo "4. 测试快捷键: Alt + 方向键切换面板"
echo "5. 按 F5 重新加载配置"

echo ""
echo "📖 如果配置未生效，请查看:"
echo "  - quickstart.md: 快速开始指南"
echo "  - troubleshooting.md: 故障排除指南"