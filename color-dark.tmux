# Byobu Kaku 配置 - 深色主题
# 类似 Kaku 的深色主题

# 状态栏颜色（深色主题）
set -g status-style bg=black,fg=white

# 当前窗口颜色
set -g window-status-current-style bg=white,fg=black

# 其他窗口颜色
set -g window-status-style bg=black,fg=white

# 窗口边框颜色
set -g pane-border-style fg=white
set -g pane-active-border-style fg=green

# 消息颜色
set -g message-style bg=black,fg=white

# 命令行颜色
set -g command-style bg=black,fg=white

# 模式颜色（复制模式等）
set -g mode-style bg=white,fg=black

# 状态栏左侧样式
set -g status-left-style bg=black,fg=white

# 状态栏右侧样式
set -g status-right-style bg=black,fg=white

# 窗口状态格式（深色主题）
set -g window-status-format "#[fg=white,bg=black]#{window_index} #{b:pane_current_path}"
set -g window-status-current-format "#[fg=black,bg=white]#{window_index} #{b:pane_current_path}*"
