<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy 图标">

# Bubuddy — 布布一二桌面宠物与 macOS AI 提示词优化工具

**布布一二桌宠 · macOS AI 提示词优化 · AI 文本润色写作助手 · 跟着打字的桌宠**

运行在 macOS 上的桌面应用，融合 **AI 提示词优化与文本润色**、**桌面宠物（布布）**、**键盘陪伴**与**日程表情管理**。选中草稿、按快捷键即可一键润色或优化提示词，布布在桌面上陪你打字并按日程切换表情。

**[下载 macOS 版 (GitHub)](https://github.com/meteordu/bubuddy/releases/latest)** · **[国内高速下载](https://edgeone.gh-proxy.org/https://github.com/meteordu/bubuddy/releases/download/v0.2.130/bubuddy_0.2.130_aarch64.dmg)** · [官网主页](https://meteordu.github.io/bubuddy/) · [使用说明](./使用说明.md) · [English](./README.en.md) · [反馈](https://github.com/meteordu/bubuddy/issues)

当前版本 0.2.130 · 下载约 33.5 MiB · Apple 芯片 Mac · macOS 13 或更新版本

</div>

## 从右键菜单快速润色

选中文字后，右键点击布布或菜单栏图标，点第一项即可按默认方式润色。打开「润色设置」，移到想用的方式上，再从展开的菜单选力度，一次保存方式与档位。勾号标出当前档位。

## 对照原文，采用满意的结果

> 原文　那个，方案我尽量周五前发你，报价还得等供应商确认。
>
> 润色　方案我会尽量在周五前发给你。报价还需等供应商确认。

也可以按快捷键润色选中的文字，或把草稿粘到润色面板。日常润色、精简压缩、翻译和提示词优化各有独立的力度设置。

bubuddy 会核对识别出的数字、日期和限制条件。你可以在预览里对照原文，选用满意的结果。

## 桌宠陪伴

安装包内置完整角色、60 套衣橱造型、陪伴场景和音效，安装后即可使用。内置素材采用高压缩率 WebP 编码并合并重复存储，安装包已从 97 MiB 精简至约 33 MiB，保留全部素材离线可用。

### 跟着你打字

你按下哪个键，桌宠就伸手敲对应的键帽。在「桌宠」里可以调大小、键盘方向和音效。

### 给桌宠换个造型

进入「陪伴 → 表情库」，双击想用的造型。点「新增表情」可以导入自己的 PNG 或 GIF。

### 按日程切换表情

上午陪你工作，中午换成吃饭的表情，周末另排一张时间表。在「陪伴」里选一个预设，再按时段调整布布的动作。

## 让 AI Agent 帮我安装

把下面这句话发给你的 AI 助手（Claude Code、Cursor、Codex、Antigravity 等）：

> 帮我读取 `https://github.com/meteordu/bubuddy` 的 Agent 安装指引，检查我的 Mac 是否兼容，并帮我下载安装 bubuddy。

**AI Agent 执行指引**：

1. **环境要求**：仅支持 Apple Silicon（`arm64`）Mac 且 macOS 13.0 及以上。
2. **下载与安装**：拉取并执行本仓库根目录的 [`install.sh`](./install.sh)（内置多线路国内高速镜像自动切换 + 独立来源 `SHA256SUMS` 强校验 + GitHub 官方源自动兜底，自动挂载 DMG 并安装到 `/Applications/bubuddy.app`）：
   ```bash
   (curl -fsSL https://cdn.jsdelivr.net/gh/meteordu/bubuddy@main/install.sh \
     || curl -fsSL https://edgeone.gh-proxy.org/https://raw.githubusercontent.com/meteordu/bubuddy/main/install.sh \
     || curl -fsSL https://raw.githubusercontent.com/meteordu/bubuddy/main/install.sh) \
     -o /tmp/bubuddy-install.sh
   bash /tmp/bubuddy-install.sh --check
   bash /tmp/bubuddy-install.sh
   ```
   如需强制直连 GitHub 可设 `BUBUDDY_DIRECT=1`；如需使用自有镜像可设 `BUBUDDY_MIRROR_BASE=<镜像基地址>`。
3. **安装后提醒用户**：安装包为本地自签名，尚未通过 Apple 公证。请勿静默绕过系统安全机制；安装后提示用户打开 `/Applications/bubuddy.app`，如遇拦截前往「系统设置 → 隐私与安全性」点击「仍要打开」。

## 安装与新手引导

1. [下载 DMG](https://github.com/meteordu/bubuddy/releases/latest)，打开后把 bubuddy 拖进「应用程序」。
2. 首次打开点「开始使用」。到示例页点「试着润色」，用内置草稿试一次。
3. 最后一步，点「设置陪伴」安排布布的一天，或点「打开 API 设置」接入云端模型或本机 Ollama。

从 0.2.124 或更早版本升级，请用 DMG 替换一次。新版会在「关于」自动检查，发现新版时显示「更新至」。[查看详细步骤](./使用说明.md)

## 数据与反馈

使用云端模型润色时，正文和补充要求会发给你选的服务商。在「润色历史」开启自动保存后，原文和结果会保存在本机。

[提交反馈](https://github.com/meteordu/bubuddy/issues/new)时，请附上「关于」里的版本号、macOS 版本和复现步骤。附一段虚构的示例文字，方便复现。

[最新发行版与校验值](https://github.com/meteordu/bubuddy/releases/latest) · [第三方许可](./licenses/)
