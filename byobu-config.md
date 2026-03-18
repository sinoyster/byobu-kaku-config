# Byobu Configuration Details

This document details the Byobu configuration file structure and how to configure the current path display feature.

## 1. Byobu Configuration File Structure

### 1.1 Configuration File Locations

Byobu configuration files are located at:

```
~/.config/byobu/          # User configuration directory (XDG standard)
~/.byobu/                 # User configuration directory (traditional location)
/usr/share/byobu/         # System configuration directory
```

### 1.2 Main Configuration Files

| File | Description |
|------|------|
| `.tmux.conf` | Tmux configuration file (main configuration) |
| `statusrc` | Status bar display configuration |
| `color.tmux` | Color configuration |
| `datetime.tmux` | Date/time configuration |
| `keybindings.tmux` | Shortcut configuration |
| `profile.tmux` | Profile configuration |

## 2. Byobu Backend Selection

### 2.1 View Current Backend

```bash
byobu-select-backend
```

### 2.2 Switch to tmux Backend

```bash
byobu-select-backend tmux
```

### 2.3 Switch to screen Backend

```bash
byobu-select-backend screen
```

**Note:** This configuration is primarily for tmux backend.

## 3. Configuring Current Path Display

### 3.1 Create User Configuration File

```bash
# Create configuration directory (if it doesn't exist)
mkdir -p ~/.config/byobu

# Create tmux configuration file
touch ~/.config/byobu/.tmux.conf
```

### 3.2 Basic Path Display Configuration

Add the following to `~/.config/byobu/.tmux.conf`:

```tmux
# Enable automatic window renaming
set -g automatic-rename on

# Set window automatic rename format (show current directory basename)
set -g automatic-rename-format "#{b:pane_current_path}"

# Update window status format
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"
set -g window-status-format "#{window_index} #{b:pane_current_path}"

# Set status bar update interval (seconds)
set -g status-interval 5
```

### 3.3 Advanced Path Display Configuration

```tmux
# Replace home directory with ~
set -g window-status-format "#{window_index} #{s|$HOME|~|:pane_current_path}"

# Limit path length
set -g window-status-format "#{window_index} #{=|-24|…;s|$HOME|~|:pane_current_path}"

# Display current path in status bar
set -g status-left '#{pane_current_path} '
```

## 4. Shortcut Configuration

### 4.1 Basic Shortcuts

Byobu uses function keys (F1-F12) as default shortcuts:

| Shortcut | Function |
|--------|------|
| F2 | New window |
| F3/F4 | Previous/Next window |
| F6 | Disconnect/Reconnect session |
| F7 | History scroll |
| F8 | Rename window |
| F9 | Configuration menu |
| F12 | Lock screen |

### 4.2 Custom Shortcuts

Add to `~/.config/byobu/.tmux.conf`:

```tmux
# Split panel (vertical/horizontal)
bind-key v split-window -h -c "#{pane_current_path}"
bind-key s split-window -v -c "#{pane_current_path}"

# Panel navigation
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D

# Window navigation
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window

# Reload configuration
bind-key r source-file ~/.config/byobu/.tmux.conf \; display-message "Config reloaded!"
```

## 5. Status Bar Configuration

### 5.1 View Status Bar Configuration

```bash
# View current status bar configuration
cat ~/.config/byobu/status

# View status bar scripts
ls /usr/share/byobu/status/
```

### 5.2 Custom Status Bar Display

Edit `~/.config/byobu/status`:

```bash
# Tmux status bar left side display
tmux_left="logo #distro release #arch session"

# Tmux status bar right side display
tmux_right="#network #disk_io #custom #entropy raid reboot_required updates_available #apport #services #mail #users uptime #fan_speed #cpu_temp #battery #wifi_quality #processes #packages load_average cpu_count cpu_freq memory #swap disk #whoami #hostname #ip_address #time_utc date time"
```

### 5.3 Status Bar Comparison: Custom vs Default

**Custom Configuration (This Project):**

| Position | Content | Description |
|----------|---------|-------------|
| Left | `[Manjaro]` or `[Manjaro] hostname` | OS distribution icon/name, plus hostname if SSH |
| Right | `HH:MM DD-Mon-YY` | Simple date and time display |

**Default Byobu Configuration:**

| Position | Content | Description |
|----------|---------|-------------|
| Left | `〣 26.0.3` | Byobu logo + kernel release version |
| Right | `1! 4d20h 0.35 12x1.8GHz 46.7G 11% 864G 55% ...` | Session indicator, uptime, load, CPU count/freq, memory, swap, disk, user, hostname, IP, time |

**Key Differences:**
- **Custom**: Minimalist, focuses on essential info (OS logo, hostname when SSH, time)
- **Default**: Rich information display including system metrics (uptime, load, CPU, memory, disk, network)

**Switching Between Configurations:**

To use default Byobu status bar instead of custom:

```bash
# In ~/.config/byobu/.tmux.conf, replace status-left and status-right:

# Use byobu's built-in status (default)
set -g status-left '#(byobu-status tmux_left)'
set -g status-right '#(byobu-status tmux_right)'$BYOBU_DATE$BYOBU_TIME

# Or customize byobu status elements (edit /usr/share/byobu/status/status)
# Common elements:
#   logo          - Byobu logo symbol (〣)
#   #distro       - Linux distribution name
#   release       - Kernel release version
#   #arch         - System architecture
#   session       - Session indicator
#   network       - Network connection status
#   uptime        - System uptime
#   load_average  - CPU load average
#   memory        - Memory usage
#   disk          - Disk usage
#   #whoami       - Current username
#   #hostname     - Hostname (always shown)
#   #ip_address   - IP address
#   date, time    - Date and time
```

**Status-left SSH Detection:**

This configuration automatically detects SSH connections and displays hostname when connected remotely:

```tmux
# Shows [Manjaro] on local, [Manjaro] hostname when SSH'd
set -g status-left '#(if [ -n "$SSH_CLIENT" ] || [ -n "$SSH_CONNECTION" ]; then echo "[$BYOBU_DISTRO] #h"; else echo "[$BYOBU_DISTRO]"; fi) '
```

### 5.4 Add Custom Status Items

Create custom status script:

```bash
# Create custom status script directory
mkdir -p ~/.config/byobu/status

# Create custom status script
cat > ~/.config/byobu/status/custom << 'EOF'
#!/bin/bash
# Custom status display: current path
echo "$(pwd)"
EOF

chmod +x ~/.config/byobu/status/custom
```

## 6. Color Configuration

### 6.1 View Color Configuration

```bash
cat ~/.config/byobu/color.tmux
```

### 6.2 Custom Colors

Edit `~/.config/byobu/color.tmux`:

```tmux
# Status bar color
set -g status-style bg=black,fg=white

# Current window color
set -g window-status-current-style bg=white,fg=black

# Window border color
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green
```

## 7. Applying Configuration

### 7.1 Reload Configuration

In Byobu session:

1. Press `F5` to reload configuration
2. Or press `Ctrl + r` (if configured)
3. Or exit and restart Byobu

### 7.2 Verify Configuration

```bash
# Check if tmux configuration is loaded
tmux show-options -g | grep automatic-rename

# Check window status format
tmux show-options -gw window-status-format
```

## 8. Troubleshooting

### 8.1 Configuration Not Taking Effect

1. Check if configuration file path is correct
2. Confirm using tmux backend
3. Reload configuration or restart Byobu

### 8.2 Shortcut Conflicts

1. Check for system shortcut conflicts
2. Customize shortcuts in `~/.config/byobu/.tmux.conf`

### 8.3 Color Display Issues

1. Check if terminal supports true color
2. Adjust color configuration

## 9. Reference Links

- [Byobu Official Documentation](https://www.byobu.org/)
- [Byobu GitHub](https://github.com/dustinkirkland/byobu)
- [Tmux Manual Page](https://man7.org/linux/man-pages/man1/tmux.1.html)