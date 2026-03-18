#!/bin/bash
# Verify Byobu configuration is correctly applied

echo "🔍 Verifying Byobu Kaku configuration..."
echo ""

# Check if configuration file exists
if [ -f ~/.config/byobu/.tmux.conf ]; then
    echo "✅ Configuration file exists: ~/.config/byobu/.tmux.conf"
else
    echo "❌ Configuration file does not exist"
    exit 1
fi

# Check key configuration items
echo ""
echo "📋 Checking key configuration items:"

# Check automatic rename format
if grep -q "automatic-rename-format" ~/.config/byobu/.tmux.conf; then
    echo "✅ Automatic rename format configured"
    grep "automatic-rename-format" ~/.config/byobu/.tmux.conf | head -1
else
    echo "❌ Automatic rename format not configured"
fi

# Check window status format
if grep -q "window-status-current-format" ~/.config/byobu/.tmux.conf; then
    echo "✅ Window status format configured"
else
    echo "❌ Window status format not configured"
fi

# Check mouse support
if grep -q "mouse on" ~/.config/byobu/.tmux.conf; then
    echo "✅ Mouse support enabled"
else
    echo "❌ Mouse support not enabled"
fi

# Check panel split shortcuts
if grep -q "split-window" ~/.config/byobu/.tmux.conf; then
    echo "✅ Panel split shortcuts configured"
else
    echo "❌ Panel split shortcuts not configured"
fi

# Check panel navigation shortcuts
if grep -q "select-pane" ~/.config/byobu/.tmux.conf; then
    echo "✅ Panel navigation shortcuts configured"
else
    echo "❌ Panel navigation shortcuts not configured"
fi

echo ""
echo "🔧 Testing methods:"
echo "1. Launch Byobu: byobu"
echo "2. Navigate to different directories: cd /var/log, cd /etc, cd ~"
echo "3. Check if window titles display directory names"
echo "4. Test shortcuts: Alt + arrow keys to switch panels"
echo "5. Press F5 to reload configuration"

echo ""
echo "📖 If configuration is not effective, please see:"
echo "  - quickstart.md: Quick start guide"
echo "  - troubleshooting.md: Troubleshooting guide"
