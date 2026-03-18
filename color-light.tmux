# Byobu Kaku Configuration - Light Theme
# Similar to Kaku's light theme

# Status bar colors (light theme)
set -g status-style bg=white,fg=black

# Current window color
set -g window-status-current-style bg=black,fg=white

# Other window colors
set -g window-status-style bg=white,fg=black

# Window border colors
set -g pane-border-style fg=black
set -g pane-active-border-style fg=blue

# Message colors
set -g message-style bg=white,fg=black

# Command line colors
set -g command-style bg=white,fg=black

# Mode colors (copy mode, etc.)
set -g mode-style bg=black,fg=white

# Status bar left style
set -g status-left-style bg=white,fg=black

# Status bar right style
set -g status-right-style bg=white,fg=black

# Window status format (light theme)
set -g window-status-format "#[fg=black,bg=white]#{window_index} #{b:pane_current_path}"
set -g window-status-current-format "#[fg=white,bg=black]#{window_index} #{b:pane_current_path}*"
