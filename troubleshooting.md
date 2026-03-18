# Troubleshooting Guide

This document helps you resolve issues with Byobu configuration not taking effect.

## 1. Common Problems

### 1.1 Configuration Not Taking Effect

**Symptoms:** Window title still shows command name (e.g., `zsh`, `vim`), not current directory.

**Possible Causes:**
1. Configuration file not loading correctly
2. System configuration overriding user configuration
3. Tmux version too low
4. Configuration not reloaded

**Solutions:**

#### Step 1: Check Configuration File

```bash
# Check if configuration file exists
ls -la ~/.config/byobu/.tmux.conf

# Check configuration file content
cat ~/.config/byobu/.tmux.conf
```

#### Step 2: Check Tmux Version

```bash
tmux -V
```

**Requirement:** Tmux 2.3 or higher

#### Step 3: Reload Configuration

In Byobu session:
1. Press `F5` to reload configuration
2. Or press `Ctrl + b` then `:` enter `source-file ~/.config/byobu/.tmux.conf`

#### Step 4: Check if Configuration is Loaded

In Byobu session:
1. Press `Ctrl + b` then `:` to enter command mode
2. Enter: `show-options -g automatic-rename-format`
3. Should display: `automatic-rename-format "#{b:pane_current_path}"`

### 1.2 Shortcuts Not Working

**Symptoms:** Alt + arrow keys cannot switch panels.

**Solutions:**

#### Check Terminal Settings

1. Ensure terminal supports Alt key combinations
2. Check Alt key mapping in terminal settings

#### Test Shortcuts

In Byobu:
1. Press `Ctrl + b` then `:` to enter command mode
2. Enter: `list-keys`
3. Look for M-Left, M-Right, etc. shortcuts

### 1.3 Mouse Support Not Working

**Symptoms:** Cannot switch panels or adjust size with mouse clicks.

**Solutions:**

#### Check Mouse Settings

In Byobu session:
1. Press `Ctrl + b` then `:` to enter command mode
2. Enter: `show-options -g mouse`
3. Should display: `mouse on`

#### Enable Mouse Support

If not enabled, add to `~/.config/byobu/.tmux.conf`:
```tmux
set -g mouse on
```

## 2. Advanced Troubleshooting

### 2.1 Check Configuration Loading Order

Byobu configuration loading order:
1. `/usr/share/byobu/profiles/tmux` (system configuration)
2. `~/.config/byobu/.tmux.conf` (user configuration)

User configuration should override system configuration, but sometimes system configuration loads first.

### 2.2 Force Override System Configuration

If system configuration overrides user configuration, use:

#### Method 1: Use set-window-option

```tmux
set-window-option -g automatic-rename-format "#{b:pane_current_path}"
```

#### Method 2: Add at End of Configuration File

Add configuration to end of `~/.config/byobu/.tmux.conf`:

```tmux
# Force set (after system configuration)
set-window-option -g automatic-rename-format "#{b:pane_current_path}"
set-window-option -g window-status-current-format "#{window_index} #{b:pane_current_path}*"
set-window-option -g window-status-format "#{window_index} #{b:pane_current_path}"
```

### 2.3 Check Tmux Session

#### View Current Session

```bash
# In terminal (not Byobu)
tmux list-sessions
```

#### Kill All Tmux Sessions

```bash
# Use with caution! Will close all tmux sessions
tmux kill-server
```

#### Restart Byobu

```bash
# Exit Byobu (in Byobu press Ctrl + b then d)
# Then restart
byobu
```

## 3. Test Configuration

### 3.1 Start Test Session

```bash
# Start new Byobu session
byobu

# Or start test session
byobu-tmux new-session -s test
```

### 3.2 Verify Path Display

1. Create new window (press `F2`)
2. Navigate to different directories:
   ```bash
   cd /var/log
   cd /etc
   cd ~
   ```
3. Check if window title displays directory name

### 3.3 Test Shortcuts

| Shortcut | Function | Test Method |
|--------|------|----------|
| `Alt + arrow keys` | Switch panels | Press Alt + Left/Right/Up/Down |
| `Ctrl + PageUp/PageDown` | Switch windows | Press Ctrl + PageUp/PageDown |
| `F5` | Reload configuration | Press F5 |
| `Ctrl + b` then `v` | Vertical split | Press Ctrl+b, then v |
| `Ctrl + b` then `s` | Horizontal split | Press Ctrl+b, then s |

## 4. Logs and Debugging

### 4.1 View Tmux Logs

```bash
# Start Tmux with logging enabled
tmux -vv new-session

# Log files usually in /tmp/tmux-*
```

### 4.2 Check Tmux Options

In Byobu session:
1. Press `Ctrl + b` then `:` to enter command mode
2. Enter following commands to check configuration:

```tmux
# Check automatic rename
show-options -g automatic-rename
show-options -g automatic-rename-format

# Check window status format
show-options -gw window-status-format
show-options -gw window-status-current-format

# Check mouse settings
show-options -g mouse

# List all bound keys
list-keys
```

## 5. Common Error Messages

### 5.1 "no server running"

**Error:** `no server running on /tmp/tmux-1001/default`

**Cause:** No running Tmux server

**Solution:** Start Byobu: `byobu`

### 5.2 "bad option"

**Error:** `bad option: automatic-rename-format`

**Cause:** Tmux version too low

**Solution:** Upgrade Tmux to 2.3+ version

### 5.3 "not a valid option"

**Error:** `not a valid option: window-status-current-format`

**Cause:** Tmux version too low

**Solution:** Upgrade Tmux to 2.3+ version

### 5.4 "unknown command: left-of" or "invalid option: command-style"

**Error 1:** `unknown command: left-of`

**Cause:** Invalid swap-pane syntax. The `{left-of}` and `{right-of}` syntax is not valid in tmux 3.0+.

**Solution:** Update swap-pane commands to use -U/-D flags:

```tmux
# OLD (incorrect):
bind-key -n C-M-Left swap-pane -s {left-of}
bind-key -n C-M-Right swap-pane -s {right-of}

# NEW (correct):
bind-key -n C-M-Left swap-pane -U  # Swap with pane above
bind-key -n C-M-Right swap-pane -D  # Swap with pane below
```

**Error 2:** `invalid option: command-style`

**Cause:** The `command-style` option is not supported in all tmux versions.

**Solution:** Remove `command-style` from color configuration files:

```tmux
# Remove this line from color-dark.tmux and color-light.tmux:
# set -g command-style bg=black,fg=white
```

The `message-style` option provides similar functionality and is supported:

```tmux
# Keep message-style instead:
set -g message-style bg=black,fg=white
```

## 6. System-Specific Issues

### 6.1 Ubuntu/Debian

```bash
# Check Tmux version
tmux -V

# If version is too low, install latest version
sudo apt update
sudo apt install tmux
```

### 6.2 CentOS/RHEL

```bash
# Check Tmux version
tmux -V

# If version is too low, need to compile and install
# Reference: https://github.com/tmux/tmux/wiki/Installing
```

### 6.3 macOS

```bash
# Install latest Tmux using Homebrew
brew install tmux

# Check version
tmux -V
```

## 7. Get Help

If above methods cannot solve the problem:

1. View Byobu documentation: https://www.byobu.org/
2. View Tmux documentation: https://github.com/tmux/tmux/wiki
3. Submit Issue on GitHub
4. Ask on Stack Overflow