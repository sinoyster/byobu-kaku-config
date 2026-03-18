#!/bin/bash
# Test if Byobu configuration is effective

echo "🔍 Testing Byobu configuration..."

# Check if configuration file exists
if [ -f ~/.config/byobu/.tmux.conf ]; then
    echo "✅ Configuration file exists: ~/.config/byobu/.tmux.conf"
else
    echo "❌ Configuration file does not exist"
    exit 1
fi

# Check configuration file content
echo ""
echo "📄 Configuration file content:"
cat ~/.config/byobu/.tmux.conf

echo ""
echo "🔍 Checking key configurations:"

# Check automatic rename format
if grep -q "automatic-rename-format" ~/.config/byobu/.tmux.conf; then
    echo "✅ Automatic rename format configured"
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

echo ""
echo "🔧 Testing methods:"
echo "1. Launch Byobu: byobu"
echo "2. Navigate to different directories: cd /var/log"
echo "3. Check if window titles display directory names"
echo "4. Press F5 to reload configuration"
echo "5. Test shortcuts: Alt + arrow keys to switch panels"

echo ""
echo "📖 If configuration is not effective, please see:"
echo "  - quickstart.md: Quick start guide"
echo "  - byobu-config.md: Detailed configuration guide"
