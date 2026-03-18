# Changelog

All notable changes to this project will be documented in this file.

## [Unreleased]

### Fixed

- **Swap-pane commands**: Fixed invalid syntax in `.tmux.conf` (lines 78-81)
  - Changed from `{left-of}`/`{right-of}` to `-U`/`-D` flags
  - Resolves "unknown command: left-of" error in tmux 3.0+
  - Syntax: `bind-key -n C-M-Left swap-pane -U` (swap with pane above)

- **Command-style option**: Removed unsupported `command-style` from color configs
  - Removed from `color-dark.tmux` (line 21-22)
  - Removed from `color-light.tmux` (line 21-22)
  - Resolves "invalid option: command-style" error
  - Kept `message-style` as alternative (supported in all versions)

- **Status bar configuration**: Simplified and enhanced
  - Simplified `status-right` to show only time: `%H:%M %d-%b-%y`
  - Added SSH detection to `status-left`
  - Shows `[Manjaro] hostname` when connected via SSH
  - Shows `[Manjaro]` only when on local machine
  - Uses `$BYOBU_DISTRO` environment variable for distribution name

- **Zoxide configuration**: Added automatic initialization for zsh
  - `install-extended.sh` now adds `eval "$(zoxide init zsh)"` to ~/.zshrc
  - Zoxide was already installed via pacman on Manjaro but not configured

### Changed

- **Documentation**: Updated multiple documentation files (English)

  - `README.md`:
    - Updated Features section to reflect simplified status bar
    - Added "SSH Detection" feature description
    - Clarified "Path Display" shows basename, not full path

  - `byobu-config.md`:
    - Added new section 5.3 "Status Bar Comparison: Custom vs Default"
    - Documented default byobu status bar components
    - Added table comparing custom vs default status bar
    - Added instructions for switching between configurations
    - Explained SSH detection in status-left

  - `troubleshooting.md`:
    - Added section 5.4 for swap-pane and command-style errors
    - Provided fix syntax and explanations

### Technical Details

**Configuration Files Modified:**
- `.tmux.conf` - Main tmux configuration
- `color-dark.tmux` - Dark theme colors
- `color-light.tmux` - Light theme colors
- `install-extended.sh` - Extended installation script

**Files Updated (Documentation):**
- `README.md`
- `byobu-config.md`
- `troubleshooting.md`

**Environment Variables Used:**
- `$BYOBU_DISTRO` - Linux distribution name (e.g., "Manjaro")
- `$SSH_CLIENT` - SSH client connection info (empty when local)
- `$SSH_CONNECTION` - SSH connection details (empty when local)

## [Previous Versions]

See individual commit history for changes before this changelog was established.
