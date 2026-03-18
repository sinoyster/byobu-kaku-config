# Byobu Kaku Configuration

[🇨🇳 中文文档](README-zh.md) | [🇬🇧 English](#)

This project provides Byobu configuration to replicate Kaku's functionality, enabling directory path display in terminal windows and simulating Kaku's interactive experience.

---

## 🎯 Project Goal

[Kaku](https://github.com/tw93/Kaku) is a WezTerm-based terminal designed for AI coding with features like zero-config launch, theme awareness, and built-in tools.

This project provides a Byobu configuration to display the current working directory path in terminal windows (using tmux backend) and simulate Kaku's interactive experience.

## 🚀 Quick Start

### 1. Install Byobu

```bash
# Ubuntu/Debian
sudo apt install byobu

# CentOS/RHEL
sudo yum install byobu

# macOS
brew install byobu

# Windows WSL (Ubuntu)
sudo apt install byobu
```

### 2. Configure Byobu to use tmux backend

```bash
byobu-select-backend tmux
```

### 3. Apply Configuration

Run the installation script:

```bash
cd ~/projects/byobu-kaku-config
./install.sh
```

### 4. Launch Byobu

```bash
byobu
```

Test by navigating directories (`cd /var/log`) and checking if window titles update.

## 🌐 Remote & WSL Support

This configuration works perfectly for:

1. **Remote SSH Sessions**: Byobu/Tmux preserves sessions even when SSH disconnects.
2. **WSL (Windows Subsystem for Linux)**: Install Byobu in WSL (Ubuntu/Debian) to get a Linux terminal experience on Windows.

**Setup for WSL:**
1. Install WSL (Ubuntu) on Windows.
2. Open WSL terminal.
3. Install Byobu: `sudo apt install byobu`.
4. Clone this repo and run `./install.sh`.

## ✨ Features

*   **Path Display**: Window titles show current directory basename.
*   **Status Bar**: Shows OS logo/distro (left) and time (right).
*   **SSH Detection**: Auto-shows hostname in status-left when connected via SSH.
*   **Panel Management**: Split vertically (`v`) / horizontally (`s`).
*   **Navigation**: Alt+Arrows for panels, Ctrl+1-9 for windows.
*   **Mouse Support**: Click, drag, scroll.
*   **Theme Switching**: Toggle Dark/Light themes (Press `T`).
*   **Smart Jump**: Use `z` command (via zoxide) for directory jumping.

## 🛠️ Extended Installation

For extra features (themes, zoxide, tools):

```bash
./install-extended.sh
```

## 🔧 Keybindings

| Function | Kaku | Byobu |
|----------|------|-------|
| New Window | Cmd+N | F2 |
| Split Vertical | Cmd+D | Ctrl+b then v |
| Split Horizontal | Cmd+Shift+D | Ctrl+b then s |
| Switch Pane | Cmd+Opt+Arrows | Alt+Arrows |
| Switch Window | Cmd+1-9 | Ctrl+1-9 |
| Reload Config | - | F5 / Ctrl+r |
| Theme Toggle | - | T |
| Lazygit | Cmd+Shift+G | g |
| Yazi | Cmd+Shift+Y | y |

## 📂 Files

*   `.tmux.conf`: Main config.
*   `color-dark.tmux` / `color-light.tmux`: Themes.
*   `theme-switch.sh`: Theme script.
*   `install.sh` / `install-extended.sh`: Install scripts.

---

## 📖 Documentation

*   [Quick Start Guide](quickstart.md)
*   [Byobu Configuration Details](byobu-config.md)
*   [Kaku Feature Comparison](kaku-comparison.md)
*   [Kaku Features Analysis](kaku-features-analysis.md)
*   [Troubleshooting](troubleshooting.md)
*   [Changelog](CHANGES.md) - Recent configuration fixes

## 📝 License

MIT License
