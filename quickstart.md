# Quick Start Guide

This guide helps you quickly configure Byobu to achieve similar functionality to Kaku, especially displaying the current path.

## 1. Install Byobu

### Ubuntu/Debian
```bash
sudo apt update
sudo apt install byobu
```

### CentOS/RHEL
```bash
sudo yum install byobu
```

### macOS
```bash
brew install byobu
```

## 2. Configure Byobu to Use tmux

```bash
# Select tmux as backend
byobu-select-backend tmux

# Verify configuration
byobu-select-backend
```

## 3. Apply Configuration

### Method 1: Using Install Script (Recommended)

```bash
cd ~/projects/byobu-kaku-config
./install.sh
```

### Method 2: Manual Configuration File Copy

```bash
# Create configuration directory (if it doesn't exist)
mkdir -p ~/.config/byobu

# Copy configuration file
cp ~/projects/byobu-kaku-config/.tmux.conf ~/.config/byobu/.tmux.conf
```

## 4. Start Byobu

```bash
byobu
```

## 5. Verify Configuration

### 5.1 Check if Configuration is Loaded

In Byobu:
1. Press `Ctrl + b` then `:` to enter command mode
2. Enter: `show-options -g automatic-rename-format`
3. Should display: `automatic-rename-format "#{b:pane_current_path}"`

### 5.2 Test Path Display

1. Create new window (press `F2`)
2. Navigate to different directories:
   ```bash
   cd /var/log
   cd /etc
   cd ~
   ```
3. Check if window title displays directory names (e.g., `log`, `etc`, `home`)

### 5.3 Test Shortcuts

| Shortcut | Function |
|--------|------|
| `Alt + Arrow keys` | Switch panels |
| `Ctrl + PageUp/PageDown` | Switch windows |
| `Ctrl + b` then `v` | Vertical split panel |
| `Ctrl + b` then `s` | Horizontal split panel |
| `F5` | Reload configuration |
| `Ctrl + r` | Reload configuration (custom) |

## 4. Start Byobu

```bash
# Start Byobu
byobu

# Or start in existing terminal
byobu-tmux
```

## 5. Verify Configuration

### 5.1 Check Path Display

1. Start Byobu
2. Navigate to different directories (e.g., `cd /var/log`)
3. Check if window title displays current directory name

### 5.2 Test Shortcuts

| Shortcut | Function |
|--------|------|
| `Alt + Arrow keys` | Switch panels |
| `Ctrl + PageUp/PageDown` | Switch windows |
| `v` | Vertical split panel |
| `s` | Horizontal split panel |
| `F5` | Reload configuration |

## 6. Troubleshooting

If configuration doesn't take effect, please see [Troubleshooting Guide](troubleshooting.md) or run:

```bash
cd ~/projects/byobu-kaku-config
./test-config.sh
```

## 7. Common Commands

### 7.1 Byobu Session Management

```bash
# Start new session
byobu

# Attach to existing session
byobu-tmux attach

# List all sessions
byobu-tmux list-sessions

# Disconnect current session (press F6 in Byobu)
```

### 7.2 Tmux Commands (Used in Byobu)

```bash
# In Byobu, press Ctrl + b then enter command
# Create new window: c
# Close window: &
# List windows: w
# Rename window: ,
```

## 7. Troubleshooting

### 7.1 Path Not Displaying

1. Check if using tmux backend: `byobu-select-backend`
2. Reload configuration: Press `F5`
3. Check tmux version: `tmux -V` (needs 2.3+)

### 7.2 Shortcuts Not Working

1. Check configuration file path: `~/.config/byobu/.tmux.conf`
2. Reload configuration: Press `F5`
3. Check for shortcut conflicts

### 7.3 Color Display Issues

1. Check if terminal supports true color
2. Adjust color configuration

## 8. Next Steps

1. Read [Detailed Configuration Guide](byobu-config.md)
2. Understand [Tmux Configuration Details](tmux-config.md)
3. View [Kaku Feature Comparison](kaku-comparison.md)
4. Customize your configuration to fit your workflow

## 9. Recommended Tools

### 9.1 Smart Directory Jump

```bash
# Install z command
git clone https://github.com/rupa/z.git ~/z
echo '. ~/z/z.sh' >> ~/.bashrc

# Or use zoxide (more modern)
cargo install zoxide
echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
```

### 9.2 Beautify Prompt

```bash
# Install starship
curl -sS https://starship.rs/install.sh | sh
echo 'eval "$(starship init bash)"' >> ~/.bashrc
```

### 9.3 Git Integration Tools

```bash
# Install lazygit (TUI Git tool)
brew install lazygit  # macOS
sudo apt install lazygit  # Ubuntu/Debian

# Install tig (text mode Git browser)
brew install tig
sudo apt install tig
```

## 10. Get Help

- Byobu Documentation: https://www.byobu.org/
- Tmux Manual: `man tmux`
- Byobu Shortcuts: Press `F1` for help