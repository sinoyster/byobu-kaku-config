# Tmux Configuration Details

This document details how to configure the current path display functionality in Tmux.

## 1. Basic Path Display Configuration

### 1.1 Automatic Window Renaming

```tmux
# Use current directory's basename as window name
set-option -g automatic-rename-format "#{b:pane_current_path}"

# Use full path as window name
set-option -g automatic-rename-format "#{pane_current_path}"
```

### 1.2 Window Status Format

```tmux
# Current window format
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"

# Other windows format
set -g window-status-format "#{window_index} #{b:pane_current_path}"
```

## 2. Advanced Path Formatting

### 2.1 Replace Home Directory with ~

```tmux
# Replace $HOME with ~
set -g window-status-format "#{window_index} #{s|$HOME|~|:pane_current_path}"
```

### 2.2 Only Show Directory Name (basename)

```tmux
# Use b: prefix to get basename
set -g window-status-format "#{window_index} #{b:pane_current_path}"
```

### 2.3 Limit Path Length

```tmux
# Limit display length to 24 characters, use ellipsis
set -g window-status-format "#{window_index} #{=|-24|…;s|$HOME|~|:pane_current_path}"
```

### 2.4 Complex Format Combination

```tmux
# Show directory name, replace ~, only show last part
set -g window-status-format "#{window_index} #{s|$HOME|~|;s|.*/||:pane_current_path}"
```

## 3. Status Bar Path Display

### 3.1 Display Path on Status Bar Left Side

```tmux
# Display current path
set -g status-left '#{pane_current_path} '

# Limit length
set -g status-left '#{=|-30|…;pane_current_path} '
```

### 3.2 Display Path on Status Bar Right Side

```tmux
# Display current path and time
set -g status-right '#{pane_current_path} | %H:%M %d-%b'
```

## 4. Format Variables Detailed

### 4.1 Path Related Variables

| Variable | Description |
|------|------|
| `#{pane_current_path}` | Current panel's current working directory |
| `#{b:pane_current_path}` | Current panel directory's basename |
| `#{d:pane_current_path}` | Current panel directory's dirname |
| `#{pane_title}` | Panel title |

### 4.2 Window Related Variables

| Variable | Description |
|------|------|
| `#{window_index}` | Window index (starts from 0) |
| `#{window_name}` | Window name |
| `#{window_panes}` | Number of panels in window |
| `#{window_active}` | Whether it's the active window |

### 4.3 Panel Related Variables

| Variable | Description |
|------|------|
| `#{pane_index}` | Panel index |
| `#{pane_current_command}` | Currently running command |
| `#{pane_pid}` | Panel process ID |

## 5. Configuration Examples

### 5.1 Complete Configuration Example

```tmux
# Basic settings
set -g base-index 1
set -g pane-base-index 1
set -g status-interval 5

# Window title shows current directory
set -g automatic-rename on
set -g automatic-rename-format "#{b:pane_current_path}"

# Window status format
set -g window-status-format "#{window_index} #{b:pane_current_path}"
set -g window-status-current-format "#{window_index} #{b:pane_current_path}*"

# Status bar displays current path
set -g status-left '#{pane_current_path} '
set -g status-right '%H:%M %d-%b'

# Color configuration
set -g status-style bg=black,fg=white
set -g window-status-current-style bg=white,fg=black
```

### 5.2 Simplified Configuration Example

```tmux
# Simplest path display configuration
set -g automatic-rename-format "#{b:pane_current_path}"
set -g status-interval 5
```

## 6. Common Issues

### 6.1 Path Not Updating

- Increase `status-interval` value (default 15 seconds)
- Ensure tmux version >= 2.3

### 6.2 Path Display Incorrect

- Check if automatic renaming is enabled: `set -g automatic-rename on`
- Ensure path variable is correct: `#{pane_current_path}`

### 6.3 Special Character Display Issues

- Quote path variables
- Avoid special characters in format strings

## 7. Reference Links

- [Tmux Formats Documentation](https://github.com/tmux/tmux/wiki/Formats)
- [Tmux Manual](https://man7.org/linux/man-pages/man1/tmux.1.html)