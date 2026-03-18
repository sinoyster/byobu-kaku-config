# Kaku Feature Comparison with Byobu

This document compares Kaku and Byobu features and explains how to implement similar functionality in Byobu.

## 1. Feature Comparison Table

| Feature | Kaku (WezTerm) | Byobu (Tmux) | Implementation Method |
|------|----------------|--------------|----------|
| Window path display | ✅ Built-in | ⚠️ Needs configuration | Configure `automatic-rename-format` |
| Panel split | ✅ Built-in | ✅ Built-in | Bind shortcuts |
| Mouse support | ✅ Built-in | ✅ Built-in | `set -g mouse on` |
| Tab navigation | ✅ Built-in | ✅ Built-in | F3/F4 or custom shortcuts |
| Status bar display | ✅ Built-in | ✅ Built-in | Configure status bar format |
| Theme switch | ✅ Built-in | ⚠️ Needs configuration | Configure color files |
| Smart jump (z) | ✅ Built-in | ⚠️ Needs installation | Install z or zoxide |
| AI assistant | ✅ Built-in | ❌ Not supported | Needs external tools |

## 2. Kaku Feature Implementation in Byobu

### 2.1 Window Path Display

**Kaku:** Automatically displays current directory in window title

**Byobu Implementation:**
```tmux
# ~/.config/byobu/.tmux.conf
set -g automatic-rename-format "#{b:pane_current_path}"
set -g status-interval 5
```

### 2.2 Panel Split

**Kaku Shortcuts:**
- `Cmd + D` - Vertical split
- `Cmd + Shift + D` - Horizontal split

**Byobu Implementation:**
```tmux
# ~/.config/byobu/.tmux.conf
bind-key v split-window -h -c "#{pane_current_path}"  # Vertical split
bind-key s split-window -v -c "#{pane_current_path}"  # Horizontal split
```

### 2.3 Panel Navigation

**Kaku Shortcuts:**
- `Cmd + Opt + Arrows` - Switch panels

**Byobu Implementation:**
```tmux
# ~/.config/byobu/.tmux.conf
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D
```

### 2.4 Window Navigation

**Kaku Shortcuts:**
- `Cmd + 1-9` - Switch to specific window
- `Cmd + Shift + [ ]` - Previous/Next window

**Byobu Implementation:**
```tmux
# ~/.config/byobu/.tmux.conf
bind-key -n C-1 select-window -t:1
bind-key -n C-2 select-window -t:2
# ... continue configuring 3-9
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window
```

### 2.5 Mouse Support

**Kaku:** Built-in mouse support

**Byobu Implementation:**
```tmux
# ~/.config/byobu/.tmux.conf
set -g mouse on
set -g mouse-resize-pane on
set -g mouse-select-pane on
set -g mouse-select-window on
```

### 2.6 Smart Jump (z command)

**Kaku:** Built-in `z` command

**Byobu Implementation:**
```bash
# Install z command
git clone https://github.com/rupa/z.git ~/z
echo '. ~//z/z.sh' >> ~/.bashrc

# Or use zoxide (more modern alternative)
cargo install zoxide
echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
```

### 2.7 Status Bar Display

**Kaku:** Built-in status bar showing current path and other information

**Byobu Implementation:**
```tmux
# ~/.config/byobu/.tmux.conf
set -g status-left '#{pane_current_path} '
set -g status-right '%H:%M %d-%b'
```

## 3. Shortcut Mapping Table

| Function | Kaku Shortcut | Byobu Shortcut | Configuration File |
|------|-------------|--------------|----------|
| New window | `Cmd + N` | `F2` or `Ctrl + c` | Default |
| New tab | `Cmd + T` | `F2` | Default |
| Close window | `Cmd + W` | `Ctrl + d` | Default |
| Vertical split | `Cmd + D` | `v` (custom) | `.tmux.conf` |
| Horizontal split | `Cmd + Shift + D` | `s` (custom) | `.tmux.conf` |
| Switch panels | `Cmd + Opt + Arrows` | `Alt + Arrows` (custom) | `.tmux.conf` |
| Window navigation | `Cmd + 1-9` | `Ctrl + 1-9` (custom) | `.tmux.conf` |
| Reload | - | `F5` | Default |

## 4. Configuration Examples

### 4.1 Complete Byobu Configuration (Similar to Kaku)

```tmux
# ~/.config/byobu/.tmux.conf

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

# Mouse support
set -g mouse on

# Panel split shortcuts
bind-key v split-window -h -c "#{pane_current_path}"
bind-key s split-window -v -c "#{pane_current_path}"

# Panel navigation shortcuts
bind-key -n M-Left select-pane -L
bind-key -n M-Right select-pane -R
bind-key -n M-Up select-pane -U
bind-key -n M-Down select-pane -D

# Window navigation shortcuts
bind-key -n C-PageUp previous-window
bind-key -n C-PageDown next-window

# Reload configuration
bind-key r source-file ~/.config/byobu/.tmux.conf \; display-message "Config reloaded!"
```

### 4.2 Color Configuration (Similar to Kaku Theme)

```tmux
# ~/.config/byobu/color.tmux

# Status bar color (dark theme)
set -g status-style bg=black,fg=white

# Current window color
set -g window-status-current-style bg=white,fg=black

# Window border color
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green

# Status bar position
set -g status-position bottom
```

## 5. Difference Explanation

### 5.1 Architecture Differences

| Feature | Kaku | Byobu |
|------|------|-------|
| Underlying terminal | WezTerm | Tmux/Screen |
| Configuration language | Lua | Tmux commands |
| Cross-platform | macOS only | Linux/macOS |
| Startup speed | Extremely fast | Fast |

### 5.2 Feature Differences

**Kaku Unique Features:**
- AI assistant command suggestions
- Built-in Starship, Lazygit, Yazi integration
- macOS native integration
- WezTerm configuration compatibility

**Byobu Unique Features:**
- Supports screen backend
- Wider system integration
- More status bar options
- SSH session management

## 6. Migration Advice

### 6.1 From Kaku to Byobu

1. **Configure path display** - Configure according to this document
2. **Set shortcuts** - Map familiar shortcuts
3. **Install tools** - Install z, zoxide, starship, etc.
4. **Configure theme** - Set similar color theme

### 6.2 Maintain Workflow

1. Use same project directory structure
2. Configure similar shortcut mappings
3. Install same command line tools
4. Set similar prompt (using starship)

## 7. Reference Resources

- [Kaku GitHub](https://github.com/tw93/Kaku)
- [Byobu Documentation](https://www.byobu.org/)
- [Tmux Manual](https://man7.org/linux/man-pages/man1/tmux.1.html)