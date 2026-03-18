# Byobu Kaku 配置 (Chinese)

本项目提供 Byobu 配置方案，实现在终端窗口中显示当前工作目录路径，并模拟 Kaku 的交互体验。

---

## 🎯 项目目标

[Kaku](https://github.com/tw93/Kaku) 是一个基于 WezTerm 的终端，专为 AI 编码设计，具有零配置启动、主题感知和内置工具等特点。

本项目提供 Byobu 的配置方案，实现在 Byobu 的终端模拟器（tmux backend）中显示当前工作目录路径的功能，并模拟 Kaku 的交互体验。

## 🚀 快速开始

### 1. 安装 Byobu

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

### 2. 配置 Byobu 使用 tmux 后端

```bash
byobu-select-backend tmux
```

### 3. 应用配置

运行安装脚本：

```bash
cd ~/projects/byobu-kaku-config
./install.sh
```

### 4. 启动 Byobu

```bash
byobu
```

测试：导航到不同目录（如 `cd /var/log`），查看窗口标题是否更新。

## 🌐 远程登录与 WSL 支持

本配置完美支持以下场景：

1. **远程 SSH 登录**：Byobu/Tmux 可以在 SSH 断开后保持会话，重新连接后恢复。
2. **WSL (Windows Subsystem for Linux)**：在 WSL (Ubuntu/Debian) 中安装 Byobu，即可在 Windows 上获得 Linux 终端体验。

**WSL 配置步骤：**
1. 在 Windows 上安装 WSL (Ubuntu)。
2. 打开 WSL 终端。
3. 安装 Byobu：`sudo apt install byobu`。
4. 克隆本仓库并运行 `./install.sh`。

## ✨ 主要功能

*   **路径显示**：窗口标题自动显示当前目录名称。
*   **面板管理**：垂直分割 (`v`) / 水平分割 (`s`)。
*   **导航**：Alt+方向键切换面板，Ctrl+1-9 切换窗口。
*   **鼠标支持**：点击、拖动、滚轮。
*   **主题切换**：按 `T` 键切换深色/浅色主题。
*   **Git 集成**：状态栏显示当前分支。
*   **智能跳转**：使用 `z` 命令（通过 zoxide）快速跳转目录。

## 🛠️ 扩展安装

如需安装主题、zoxide 等扩展功能：

```bash
./install-extended.sh
```

## 🔧 快捷键映射

| 功能 | Kaku 快捷键 | Byobu 快捷键 |
|------|-------------|--------------|
| 新建窗口 | Cmd+N | F2 |
| 垂直分割 | Cmd+D | Ctrl+b 然后 v |
| 水平分割 | Cmd+Shift+D | Ctrl+b 然后 s |
| 切换面板 | Cmd+Opt+Arrows | Alt+方向键 |
| 窗口导航 | Cmd+1-9 | Ctrl+1-9 |
| 重新加载 | - | F5 / Ctrl+r |
| 主题切换 | - | T |
| Lazygit | Cmd+Shift+G | g |
| Yazi | Cmd+Shift+Y | y |

## 📂 文件结构

*   `.tmux.conf`: 主配置文件。
*   `color-dark.tmux` / `color-light.tmux`: 主题配置。
*   `theme-switch.sh`: 主题切换脚本。
*   `install.sh` / `install-extended.sh`: 安装脚本。

---

## 📖 文档

*   [快速开始指南](quickstart.md)
*   [Kaku 功能分析](kaku-features-analysis.md)
*   [扩展计划](extension-plan.md)
*   [故障排除](troubleshooting.md)

## 📝 许可证

MIT License
