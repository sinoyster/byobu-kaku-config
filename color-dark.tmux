# Byobu Kaku Configuration - Dark Theme
# Similar to Kaku's dark theme

# Status bar colors (dark theme)
set -g status-style bg=black,fg=white

# Current window color
set -g window-status-current-style bg=white,fg=black

# Other window colors
set -g window-status-style bg=black,fg=white

# Window border colors
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green

# Message colors
set -g message-style bg=black,fg=white

# Command line colors
set -g command-style bg=black,fg=white

# Mode colors (copy mode, etc.)
set -g mode-style bg=white,fg=black

# Status bar left style
set -g status-left-style bg=black,fg=white

# Status bar right style
set -g status-right-style bg=black,fg=white

# Window status format (dark theme)
set -g window-status-format "#[fg=white,bg=black]#{window_index} #{b:pane_current_path}"
set -g window-status-current-format "#[fg=black,bg=white]#{window_index} #{b:pane_current_path}*"
