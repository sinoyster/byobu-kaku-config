#!/bin/bash
# Byobu Kaku 主题切换脚本
# 用于切换深色/浅色主题

set -e

CONFIG_DIR="$HOME/.config/byobu"
THEME_FILE="$CONFIG_DIR/current-theme"

# 显示用法
show_usage() {
    echo "用法: $0 [dark|light|toggle|status]"
    echo ""
    echo "选项:"
    echo "  dark    切换到深色主题"
    echo "  light   切换到浅色主题"
    echo "  toggle  切换当前主题"
    echo "  status  显示当前主题"
    echo ""
    echo "当前主题: $(get_current_theme)"
}

# 获取当前主题
get_current_theme() {
    if [ -f "$THEME_FILE" ]; then
        cat "$THEME_FILE"
    else
        echo "dark"
    fi
}

# 设置主题
set_theme() {
    local theme=$1
    
    # 创建配置目录
    mkdir -p "$CONFIG_DIR"
    
    # 保存主题设置
    echo "$theme" > "$THEME_FILE"
    
    # 复制对应的主题配置
    if [ "$theme" = "dark" ]; then
        if [ -f "$CONFIG_DIR/color-dark.tmux" ]; then
            cp "$CONFIG_DIR/color-dark.tmux" "$CONFIG_DIR/color.tmux"
            echo "✅ 已切换到深色主题"
        else
            echo "❌ 深色主题配置文件不存在"
            exit 1
        fi
    elif [ "$theme" = "light" ]; then
        if [ -f "$CONFIG_DIR/color-light.tmux" ]; then
            cp "$CONFIG_DIR/color-light.tmux" "$CONFIG_DIR/color.tmux"
            echo "✅ 已切换到浅色主题"
        else
            echo "❌ 浅色主题配置文件不存在"
            exit 1
        fi
    else
        echo "❌ 无效的主题: $theme"
        exit 1
    fi
    
    # 如果在 tmux 会话中，重新加载配置
    if [ -n "$TMUX" ]; then
        tmux source-file "$CONFIG_DIR/.tmux.conf" 2>/dev/null && echo "💡 配置已重新加载"
    fi
}

# 主逻辑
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
        echo "当前主题: $(get_current_theme)"
        ;;
    "")
        show_usage
        ;;
    *)
        echo "❌ 未知选项: $1"
        show_usage
        exit 1
        ;;
esac
