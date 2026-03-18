#!/bin/bash
# Byobu Kaku Theme Switching Script
# Used to switch dark/light themes

set -e

CONFIG_DIR="$HOME/.config/byobu"
THEME_FILE="$CONFIG_DIR/current-theme"

# Display usage
show_usage() {
    echo "Usage: $0 [dark|light|toggle|status]"
    echo ""
    echo "Options:"
    echo "  dark    Switch to dark theme"
    echo "  light   Switch to light theme"
    echo "  toggle  Toggle current theme"
    echo "  status  Show current theme"
    echo ""
    echo "Current theme: $(get_current_theme)"
}

# Get current theme
get_current_theme() {
    if [ -f "$THEME_FILE" ]; then
        cat "$THEME_FILE"
    else
        echo "dark"
    fi
}

# Set theme
set_theme() {
    local theme=$1

    # Create configuration directory
    mkdir -p "$CONFIG_DIR"

    # Save theme setting
    echo "$theme" > "$THEME_FILE"

    # Copy corresponding theme configuration (to color-theme.tmux to avoid conflicts)
    if [ "$theme" = "dark" ]; then
        if [ -f "$CONFIG_DIR/color-dark.tmux" ]; then
            cp "$CONFIG_DIR/color-dark.tmux" "$CONFIG_DIR/color-theme.tmux"
            echo "✅ Switched to dark theme"
        else
            echo "❌ Dark theme configuration file does not exist"
            exit 1
        fi
    elif [ "$theme" = "light" ]; then
        if [ -f "$CONFIG_DIR/color-light.tmux" ]; then
            cp "$CONFIG_DIR/color-light.tmux" "$CONFIG_DIR/color-theme.tmux"
            echo "✅ Switched to light theme"
        else
            echo "❌ Light theme configuration file does not exist"
            exit 1
        fi
    else
        echo "❌ Invalid theme: $theme"
        exit 1
    fi

    # If in tmux session, reload configuration
    if [ -n "$TMUX" ]; then
        tmux source-file "$CONFIG_DIR/.tmux.conf" 2>/dev/null && echo "💡 Configuration reloaded"
    fi
}

# Main logic
case "$1" in
    dark)
        set_theme "dark"
        ;;
    light)
        set_theme "light"
        ;;
    toggle)
        CURRENT=$(get_current_theme)
        if [ "$CURRENT" = "dark" ]; then
            set_theme "light"
        else
            set_theme "dark"
        fi
        ;;
    status)
        echo "Current theme: $(get_current_theme)"
        ;;
    "")
        show_usage
        ;;
    *)
        echo "❌ Unknown option: $1"
        show_usage
        exit 1
        ;;
esac
