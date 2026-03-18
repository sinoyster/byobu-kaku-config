# Byobu Kaku Configuration Extension Plan

This document details how to extend Byobu configuration to implement more Kaku features.

## 🎯 Extension Goals

Add on existing basis:
1. Theme switching system (dark/light)
2. Git integration enhancement
3. Smart jump (zoxide)
4. Command line tools integration

## 📁 File Structure Extension

```
~/projects/byobu-kaku-config/
├── .tmux.conf                 # Main configuration file (existing)
├── color-dark.tmux           # Dark theme (new)
├── color-light.tmux          # Light theme (new)
├── theme-switch.sh           # Theme switching script (new)
├── install-extended.sh       # Extended installation script (new)
└── tools-config.md           # Tools integration documentation (new)
```

## 🎨 1. Theme Switching System

### 1.1 Create Dark Theme Configuration

Create `color-dark.tmux`:
```tmux
# Dark theme configuration
set -g status-style bg=black,fg=white
set -g window-status-current-style bg=white,fg=black
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green
set -g message-style bg=black,fg=white
```

### 1.2 Create Light Theme Configuration

Create `color-light.tmux`:
```tmux
# Light theme configuration
set -g status-style bg=white,fg=black
set -g window-status-current-style bg=black,fg=white
set -g pane-border-style fg=black
set -g pane-active-border-style fg=blue
set -g message-style bg=white,fg=black
```

### 1.3 Create Theme Switching Script

Create `theme-switch.sh`:
```bash
#!/bin/bash
# Theme switching script

THEME_FILE="$HOME/.config/byobu/current-theme"

if [ "$1" = "dark" ]; then
    echo "dark" > "$THEME_FILE"
    cp ~/.config/byobu/color-dark.tmux ~/.config/byobu/color.tmux
    echo "Switched to dark theme"
elif [ "$1" = "light" ]; then
    echo "light" > "$THEME_FILE"
    cp ~/.config/byobu/color-light.tmux ~/.config/byobu/color.tmux
    echo "Switched to light theme"
elif [ "$1" = "toggle" ]; then
    CURRENT=$(cat "$THEME_FILE" 2>/dev/null || echo "dark")
    if [ "$CURRENT" = "dark" ]; then
        "$0" light
    else
        "$0" dark
    fi
else
    echo "Usage: $0 [dark|light|toggle]"
    echo "Current theme: $(cat "$THEME_FILE" 2>/dev/null || echo 'dark')"
fi
```

### 1.4 Integrate Theme in .tmux.conf

Add to `.tmux.conf`:
```tmux
# Load color configuration
source-file ~/.config/byobu/color.tmux

# Theme switch shortcut
bind-key T run-shell "~/.config/byobu/theme-switch.sh toggle"
```

## 🔧 2. Git Integration Enhancement

### 2.1 Status Bar Git Display

Add to `.tmux.conf`:
```tmux
# Display Git branch and status
set -g status-right "#(cd #{pane_current_path} && git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'none') | %H:%M %d-%b"

# Or use more detailed Git status
set -g status-right "#(cd #{pane_current_path} && git status --porcelain 2>/dev/null | wc -l | awk '{if($1>0) print \"*\"; else print \"\"}') #(cd #{pane_current_path} && git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'none') | %H:%M"
```

### 2.2 Lazygit Integration

Add Lazygit shortcut:
```tmux
# Open Lazygit
bind-key g run-shell "lazygit"
```

## 🧭 3. Smart Jump Integration

### 3.1 Install zoxide

Add in installation script:
```bash
# Install zoxide (if not installed)
if ! command -v zoxide &> /dev/null; then
    echo "Installing zoxide..."
    if command -v cargo &> /dev/null; then
        cargo install zoxide
    elif command -v brew &> /dev/null; then
        brew install zoxide
    elif command -v apt &> /dev/null; then
        # Need to install rust first
        curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
        cargo install zoxide
    fi

    # Add to shell configuration
    if [ -f ~/.bashrc ]; then
        echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
    fi
    if [ -f ~/.zshrc ]; then
        echo 'eval "$(zoxide init zsh)"' >> ~/.zshrc
    fi
fi
```

### 3.2 Configure zoxide Initialization

Add to `.tmux.conf`:
```tmux
# zoxide initialization (in shell)
set -g default-shell "/bin/bash"
set -g default-command "exec bash -c 'eval \"$(zoxide init bash)\"; bash'"
```

## 🛠️ 4. Tools Integration

### 4.1 Starship Prompt

Install Starship:
```bash
curl -sS https://starship.rs/install.sh | sh
```

Configure Starship:
```bash
# Add to ~/.bashrc or ~/.zshrc
eval "$(starship init bash)"
```

### 4.2 Yazi File Manager

Add Yazi shortcut:
```tmux
# Open Yazi file manager
bind-key y run-shell "yazi"
```

## 📦 5. Extended Installation Script

Create `install-extended.sh`:
```bash
#!/bin/bash
# Extended installation script

set -e

echo "🚀 Starting extended installation..."

# Check directory
if [ ! -f "README.md" ]; then
    echo "❌ Please run this script in the configuration directory"
    exit 1
fi

# Create configuration directory
mkdir -p ~/.config/byobu

# Copy theme files
echo "📋 Copying theme configuration files..."
cp color-dark.tmux ~/.config/byobu/
cp color-light.tmux ~/.config/byobu/

# Set default theme
if [ ! -f ~/.config/byobu/current-theme ]; then
    echo "dark" > ~/.config/byobu/current-theme
    cp color-dark.tmux ~/.config/byobu/color.tmux
fi

# Copy main configuration
cp .tmux.conf ~/.config/byobu/.tmux.conf

# Install zoxide
echo "🔧 Installing smart jump tool..."
if ! command -v zoxide &> /dev/null; then
    if command -v cargo &> /dev/null; then
        cargo install zoxide
    elif command -v brew &> /dev/null; then
        brew install zoxide
    fi
fi

# Configure zoxide
if [ -f ~/.bashrc ]; then
    if ! grep -q "zoxide init" ~/.bashrc; then
        echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
    fi
fi

echo "✅ Extended installation complete!"
echo ""
echo "Feature list:"
echo "  ✓ Dark/light theme switching"
echo "  ✓ Git integration enhancement"
echo "  ✓ Smart jump (zoxide)"
echo ""
echo "Shortcuts:"
echo "  T - Switch theme"
echo "  g - Open Lazygit"
echo "  y - Open Yazi"
```

## 📋 6. Documentation Update

### 6.1 Update README.md

Add extension feature description:
```markdown
## ✨ Extension Features

### Theme Switching
- Press `T` to switch dark/light theme
- Supports automatic saving of current theme

### Git Integration
- Status bar shows current Git branch
- Press `g` to open Lazygit

### Smart Jump
- Use `z <directory>` to quickly jump
- Use `z -l` to list common directories

### File Management
- Press `y` to open Yazi file manager
```

### 6.2 Create tools-config.md

Create tools integration documentation.

## 🚀 Implementation Steps

### Phase 1: Create Theme System
1. Create `color-dark.tmux`
2. Create `color-light.tmux`
3. Create `theme-switch.sh`
4. Update `.tmux.conf`

### Phase 2: Git Integration
1. Update status bar configuration
2. Add Lazygit shortcut
3. Test Git display

### Phase 3: Smart Jump
1. Update installation script
2. Add zoxide installation
3. Configure shell initialization

### Phase 4: Tools Integration
1. Add Starship configuration
2. Add Yazi shortcut
3. Update documentation

## 🧪 Test Plan

### Functional Testing
1. [ ] Theme switching function
2. [ ] Git branch display
3. [ ] zoxide jump
4. [ ] Lazygit launch
5. [ ] Yazi launch

### Compatibility Testing
1. [ ] Ubuntu/Debian
2. [ ] macOS
3. [ ] CentOS/RHEL

## 📝 Notes

1. **zoxide installation**: Requires Rust environment, macOS users can use Homebrew
2. **Theme switching**: Need to reload tmux configuration (press F5)
3. **Git integration**: Need to be in Git repository to display branch
4. **Tool installation**: Some tools need manual installation (e.g., Lazygit, Yazi)

## 🎯 Summary

Through the above extensions, Byobu Kaku configuration will implement:
- ✅ Theme switching system
- ✅ Git integration enhancement
- ✅ Smart jump functionality
- ✅ Common tool integration

These features will make Byobu closer to Kaku's user experience, especially suitable for Linux/macOS users.