#!/bin/bash
# Byobu Kaku Extended Installation Script
# Installs theme system, Git integration, and tool integration

set -e

echo "🚀 Starting Byobu Kaku extended installation..."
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

# Copy theme configuration files
echo "📋 Copying theme configuration files..."
cp color-dark.tmux ~/.config/byobu/
cp color-light.tmux ~/.config/byobu/
echo "✅ Theme configuration files copied"
echo ""

# Copy theme switching script
echo "🔧 Copying theme switching script..."
cp theme-switch.sh ~/.config/byobu/
chmod +x ~/.config/byobu/theme-switch.sh
echo "✅ Theme switching script copied"
echo ""

# Set default theme
if [ ! -f ~/.config/byobu/current-theme ]; then
    echo "🎨 Setting default theme to dark..."
    echo "dark" > ~/.config/byobu/current-theme
    cp ~/.config/byobu/color-dark.tmux ~/.config/byobu/color.tmux
    echo "✅ Default theme set"
    echo ""
fi

# Copy main configuration file
echo "📋 Copying main configuration file..."
cp .tmux.conf ~/.config/byobu/.tmux.conf
echo "✅ Main configuration file copied"
echo ""

# Configure Byobu to use tmux backend
echo "🔧 Configuring Byobu to use tmux backend..."
byobu-select-backend tmux
echo "✅ Tmux backend configured"
echo ""

# Install smart jump tool (zoxide)
echo "🧭 Installing smart jump tool (zoxide)..."
if ! command -v zoxide &> /dev/null; then
    echo "zoxide not installed, attempting to install..."

    if command -v cargo &> /dev/null; then
        echo "Installing zoxide using cargo..."
        cargo install zoxide
    elif command -v brew &> /dev/null; then
        echo "Installing zoxide using Homebrew..."
        brew install zoxide
    elif command -v apt &> /dev/null; then
        echo "Detected Debian/Ubuntu system"
        echo "Please install Rust first:"
        echo "  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh"
        echo "Then run: cargo install zoxide"
    else
        echo "⚠️  Cannot automatically install zoxide, please install manually:"
        echo "  macOS: brew install zoxide"
        echo "  Linux: curl -sS https://raw.githubusercontent.com/ajeetdsouza/zoxide/main/install.sh | bash"
    fi
else
    echo "✅ zoxide already installed"
fi

# Configure zoxide shell initialization
echo "🔧 Configuring zoxide shell initialization..."
if [ -f ~/.bashrc ]; then
    if ! grep -q "zoxide init" ~/.bashrc; then
        echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
        echo "✅ Added zoxide initialization to ~/.bashrc"
    else
        echo "✅ zoxide initialization already in ~/.bashrc"
    fi
fi

if [ -f ~/.zshrc ]; then
    if ! grep -q "zoxide init" ~/.zshrc; then
        echo 'eval "$(zoxide init zsh)"' >> ~/.zshrc
        echo "✅ Added zoxide initialization to ~/.zshrc"
    else
        echo "✅ zoxide initialization already in ~/.zshrc"
    fi
fi

echo ""
echo "📝 Configuration instructions:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Main features:"
echo "  ✓ Dark/light theme switching"
echo "  ✓ Window title displays current directory path"
echo "  ✓ Git integration (status bar shows branch)"
echo "  ✓ Smart jump (zoxide)"
echo "  ✓ Panel split shortcuts (v: vertical, s: horizontal)"
echo "  ✓ Panel navigation (Alt + arrow keys)"
echo "  ✓ Window navigation (Ctrl + PageUp/PageDown)"
echo "  ✓ Mouse support"
echo "  ✓ Auto-reload configuration (Ctrl + r)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Display optional tool installation instructions
echo "🛠️  Optional tool installation:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "1. Lazygit (Git TUI):"
echo "   macOS: brew install lazygit"
echo "   Linux: https://github.com/jesseduffield/lazygit#installation"
echo ""
echo "2. Yazi (file manager):"
echo "   macOS: brew install yazi"
echo "   Linux: cargo install yazi"
echo ""
echo "3. Starship (prompt):"
echo "   curl -sS https://starship.rs/install.sh | sh"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Launch Byobu
echo "🚀 Launching Byobu..."
echo ""
echo "🎯 Extended installation completed!"
echo ""
echo "Next steps:"
echo "  1. Reload shell: source ~/.bashrc (or restart terminal)"
echo "  2. Launch Byobu: byobu"
echo "  3. Test theme switching: Press T to toggle dark/light theme"
echo "  4. Test path display: cd to different directories, check window titles"
echo "  5. Test Git integration: Enter Git repository, check status bar branch display"
echo "  6. Test shortcuts: Alt + arrow keys to switch panels"
echo "  7. Press F5 to reload configuration"
echo ""
echo "If configuration does not take effect, run:"
echo "  cd ~/projects/byobu-kaku-config"
echo "  ./test-config.sh"
echo ""
echo "For more information, see:"
echo "  - extension-plan.md: Extension plan description"
echo "  - kaku-features-analysis.md: Kaku feature analysis"
echo ""
echo "Welcome to Byobu Kaku extended configuration!"
