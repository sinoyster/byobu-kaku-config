#!/bin/bash
# Byobu Kaku Configuration Installation Script
# This script automatically configures Byobu to replicate Kaku's functionality

set -e  # Exit immediately on error

echo "🚀 Starting Byobu configuration to replicate Kaku functionality..."
echo ""

# Check if running in correct directory
if [ ! -f "README.md" ]; then
    echo "❌ Please run this script from the configuration directory"
    exit 1
fi

# Check if Byobu is installed
if ! command -v byobu &> /dev/null; then
    echo "❌ Byobu is not installed"
    echo "Please install Byobu first:"
    echo "  Ubuntu/Debian: sudo apt install byobu"
    echo "  CentOS/RHEL: sudo yum install byobu"
    echo "  macOS: brew install byobu"
    exit 1
fi

# Check if tmux is installed
if ! command -v tmux &> /dev/null; then
    echo "❌ Tmux is not installed"
    echo "Please install tmux first"
    exit 1
fi

echo "✅ Check passed: Byobu and Tmux are installed"
echo ""

# Create configuration directory
echo "📁 Creating configuration directory..."
mkdir -p ~/.config/byobu
echo "✅ Configuration directory created"
echo ""

# Backup existing configuration
if [ -f ~/.config/byobu/.tmux.conf ]; then
    BACKUP_FILE="$HOME/.config/byobu/.tmux.conf.backup.$(date +%Y%m%d_%H%M%S)"
    echo "📦 Backing up existing configuration to: $BACKUP_FILE"
    cp ~/.config/byobu/.tmux.conf "$BACKUP_FILE"
    echo "✅ Backup completed"
    echo ""
fi

# Copy configuration files
echo "📋 Copying configuration files..."
cp .tmux.conf ~/.config/byobu/.tmux.conf
echo "✅ Configuration files copied"
echo ""

# Configure Byobu to use tmux backend
echo "🔧 Configuring Byobu to use tmux backend..."
byobu-select-backend tmux
echo "✅ Tmux backend configured"
echo ""

# Display configuration instructions
echo "📝 Configuration instructions:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Main features:"
echo "  ✓ Window title displays current directory path"
echo "  ✓ Panel split shortcuts (v: vertical, s: horizontal)"
echo "  ✓ Panel navigation (Alt + arrow keys)"
echo "  ✓ Window navigation (Ctrl + PageUp/PageDown)"
echo "  ✓ Mouse support"
echo "  ✓ Auto-reload configuration (Ctrl + r)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Launch Byobu
echo "🚀 Launching Byobu..."
echo ""
echo "🎯 Configuration completed!"
echo ""
echo "Next steps:"
echo "  1. Launch Byobu: byobu"
echo "  2. Test path display: cd to different directories, check window titles"
echo "  3. Test shortcuts: Alt + arrow keys to switch panels"
echo "  4. Press F5 to reload configuration"
echo ""
echo "If configuration does not take effect, run:"
echo "  cd ~/projects/byobu-kaku-config"
echo "  ./test-config.sh"
echo ""
echo "For more information, see:"
echo "  - README.md: Project overview"
echo "  - quickstart.md: Quick start guide"
echo "  - byobu-config.md: Detailed configuration guide"
echo "  - tmux-config.md: Tmux configuration details"
echo "  - kaku-comparison.md: Kaku feature comparison"
echo ""
echo "Welcome to Byobu Kaku configuration!"
