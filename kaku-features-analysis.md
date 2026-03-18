# Kaku 功能分析与 Byobu 实现方案

本文档分析 Kaku 的各项功能，并说明哪些可以在 Byobu 项目中实现。

## 📋 Kaku 功能列表

### 1. 核心终端功能（已在 Byobu 中实现）

| 功能 | Kaku 实现 | Byobu 实现 | 状态 |
|------|-----------|------------|------|
| 窗口路径显示 | ✅ 内置 | ✅ 已配置 | ✅ 完成 |
| 面板分割 | ✅ 内置 | ✅ 已配置快捷键 | ✅ 完成 |
| 鼠标支持 | ✅ 内置 | ✅ 已配置 | ✅ 完成 |
| 标签页导航 | ✅ 内置 | ✅ 已配置快捷键 | ✅ 完成 |
| 状态栏显示 | ✅ 内置 | ✅ 已配置 | ✅ 完成 |

### 2. 交互功能（部分已实现）

| 功能 | Kaku 快捷键 | Byobu 实现 | 状态 |
|------|-------------|------------|------|
| 新建窗口/标签 | Cmd+T/N | F2 | ✅ 已实现 |
| 关闭窗口 | Cmd+W | Ctrl+d | ✅ 已实现 |
| 垂直分割 | Cmd+D | Ctrl+b v | ✅ 已实现 |
| 水平分割 | Cmd+Shift+D | Ctrl+b s | ✅ 已实现 |
| 切换面板 | Cmd+Opt+Arrows | Alt+方向键 | ✅ 已实现 |
| 窗口导航 | Cmd+1-9 | Ctrl+1-9 | ✅ 已实现 |
| 重新加载 | - | F5/Ctrl+r | ✅ 已实现 |
| 智能跳转 (z) | z <dir> | 需安装 zoxide | ⚠️ 待实现 |
| AI 辅助 | Cmd+Shift+A | ❌ 不支持 | ❌ 无法实现 |

### 3. 高级功能（可扩展实现）

| 功能 | Kaku 实现 | Byobu 实现方案 | 优先级 |
|------|-----------|----------------|--------|
| 主题切换 | 内置 | 配置颜色文件 | 高 |
| Git 集成 | 内置 | 状态栏显示分支 | 高 |
| 会话管理 | 内置 | tmux 插件或脚本 | 中 |
| 智能跳转 | 内置 z | 安装 zoxide | 高 |
| 文件管理器 | Yazi 集成 | 可配置 yazi | 中 |
| 命令行工具 | Lazygit 集成 | 可配置 lazygit | 中 |
| AI 面板 | 内置 | 无法实现 | ❌ |

### 4. Kaku 特色功能分析

#### 4.1 AI 辅助功能
- **Kaku**: 内置 AI 面板 (Cmd+Shift+A)，命令错误自动建议
- **Byobu**: 无法直接实现，但可以集成外部 AI 工具
- **建议**: 在文档中说明如何集成 AI 工具（如 Claude Code、Copilot CLI）

#### 4.2 智能跳转 (z 命令)
- **Kaku**: 内置 z 命令，学习常用目录
- **Byobu**: 可安装 zoxide（更现代的替代品）
- **建议**: 在安装脚本中添加 zoxide 安装选项

#### 4.3 文件管理器集成
- **Kaku**: Yazi 文件管理器 (Cmd+Shift+Y)
- **Byobu**: 可配置 yazi 或 ranger
- **建议**: 在配置中添加 yazi 集成

#### 4.4 Git 集成
- **Kaku**: Lazygit 集成 (Cmd+Shift+G)
- **Byobu**: 可配置 lazygit 并设置快捷键
- **建议**: 添加 lazygit 集成配置

## 🔧 可实现的功能扩展

### 1. 主题切换系统

**目标**: 实现类似 Kaku 的主题切换功能

**实现方案**:
1. 创建多个颜色配置文件（dark.tmux, light.tmux）
2. 添加主题切换脚本
3. 在状态栏显示当前主题

**配置文件结构**:
```
~/.config/byobu/
├── .tmux.conf          # 主配置
├── color-dark.tmux     # 深色主题
├── color-light.tmux    # 浅色主题
├── theme-switch.sh     # 主题切换脚本
└── statusrc            # 状态栏配置
```

### 2. Git 集成增强

**目标**: 在状态栏显示 Git 信息

**实现方案**:
```tmux
# 在状态栏显示 Git 分支
set -g status-right "#(git branch --show-current 2>/dev/null) | %H:%M %d-%b"

# 或使用更复杂的 Git 状态
set -g status-right "#(cd #{pane_current_path} && git rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'none') | %H:%M"
```

### 3. 智能跳转集成

**目标**: 集成 zoxide 实现智能目录跳转

**实现方案**:
1. 在安装脚本中添加 zoxide 安装选项
2. 配置 zoxide 初始化
3. 添加快捷键映射

**安装脚本添加**:
```bash
# 安装 zoxide
if command -v cargo &> /dev/null; then
    echo "安装 zoxide..."
    cargo install zoxide
    echo 'eval "$(zoxide init bash)"' >> ~/.bashrc
fi
```

### 4. 会话管理

**目标**: 实现会话保存和加载

**实现方案**:
```tmux
# 保存会话
bind-key S command-prompt -p "Save session as:" "run-shell 'tmux save-session ~/tmux-sessions/%1'"

# 加载会话
bind-key L command-prompt -p "Load session:" "run-shell 'tmux source-file ~/tmux-sessions/%1'"
```

### 5. 文件管理器集成

**目标**: 集成 Yazi 文件管理器

**实现方案**:
1. 在安装脚本中添加 yazi 安装选项
2. 配置快捷键打开 yazi
3. 设置 yazi 退出时返回当前目录

**配置示例**:
```tmux
# 打开 Yazi 文件管理器
bind-key y run-shell "yazi #{pane_current_path}"
```

### 6. 命令行工具集成

**目标**: 集成常用命令行工具

**工具列表**:
- **Starship**: 美丽的提示符
- **Lazygit**: Git TUI
- **Delta**: Git diff 高亮
- **Yazi**: 文件管理器
- **Zoxide**: 智能跳转

## 📝 实现优先级

### 高优先级（立即实现）
1. ✅ 主题切换系统
2. ✅ Git 集成增强
3. ✅ 智能跳转集成（zoxide）

### 中优先级（后续实现）
1. 会话管理
2. 文件管理器集成
3. 命令行工具集成

### 低优先级（可选实现）
1. 更复杂的状态栏配置
2. 插件管理系统

## 🚀 实现计划

### 阶段 1: 主题切换系统
- [ ] 创建深色/浅色主题配置文件
- [ ] 添加主题切换脚本
- [ ] 更新文档说明

### 阶段 2: Git 集成增强
- [ ] 配置状态栏显示 Git 分支
- [ ] 添加 Git 状态指示器
- [ ] 集成 lazygit 快捷键

### 阶段 3: 智能跳转集成
- [ ] 更新安装脚本添加 zoxide
- [ ] 配置 zoxide 初始化
- [ ] 添加智能跳转快捷键

### 阶段 4: 工具集成
- [ ] 集成 Starship 提示符
- [ ] 配置 Yazi 文件管理器
- [ ] 添加 lazygit 集成

## 📊 功能对比总结

| 功能类别 | Kaku | Byobu (当前) | Byobu (计划) |
|----------|------|--------------|--------------|
| 路径显示 | ✅ | ✅ | ✅ |
| 面板管理 | ✅ | ✅ | ✅ |
| 鼠标支持 | ✅ | ✅ | ✅ |
| 主题切换 | ✅ | ⚠️ | ✅ |
| Git 集成 | ✅ | ⚠️ | ✅ |
| 智能跳转 | ✅ | ⚠️ | ✅ |
| AI 辅助 | ✅ | ❌ | ❌ |
| 文件管理 | ✅ | ⚠️ | ✅ |

## 🎯 结论

Byobu 可以实现 Kaku 的大部分核心功能，包括：
- ✅ 窗口路径显示
- ✅ 面板分割和导航
- ✅ 鼠标支持
- ✅ 主题切换（需扩展）
- ✅ Git 集成（需扩展）
- ✅ 智能跳转（需安装 zoxide）

无法实现的功能：
- ❌ AI 辅助面板（需要终端模拟器级别支持）
- ❌ 原生 macOS 集成（Byobu 是跨平台的）

通过扩展配置和集成外部工具，Byobu 可以提供类似 Kaku 的体验，特别适合 Linux/macOS 用户。