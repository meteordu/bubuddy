<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy 图标">

# bubuddy

选中文字，按快捷键润色。平时，布布就在桌面上陪你打字。

**[下载 macOS 版](https://github.com/meteordu/bubuddy/releases/latest)** · [使用说明](./使用说明.md) · [English](./README.en.md) · [反馈](https://github.com/meteordu/bubuddy/issues)

Apple 芯片 Mac · macOS 13 或更新版本

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/welcome-dark.png">
  <img src="./images/welcome-light.png" width="680" alt="bubuddy 欢迎页，展示选中文字、润色预览和布布">
</picture>
</div>

## AI 润色

> 原文　那个，方案我尽量周五前发你，报价还得等供应商确认。
>
> 润色　方案我会尽量在周五前发给你。报价还需等供应商确认。

在其他 App 里选中文字，按快捷键就能润色。也可以把草稿粘进面板，只修错别字，或把一整段话写得更清楚。要缩短消息、翻译或整理提示词，直接切换润色方式。

bubuddy 会核对识别出的数字、日期和限制条件。如果无法确认写回位置，可以检查结果后手动粘贴。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/polish-dark.png">
  <img src="./images/polish.png" width="720" alt="AI 润色面板与修改力度">
</picture>

## 桌宠陪伴

上午陪你工作，中午换成吃饭的表情，周末另排一张时间表。在「陪伴」里选一个预设，就能按时段调整布布的动作。

布布也会跟着你敲键盘、点鼠标。在「桌宠」里可以调整大小和透明度，去衣橱换造型，或添加自己的 PNG、GIF。只用桌宠，无需配置模型。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/companion-dark.png">
  <img src="./images/companion.png" width="720" alt="桌宠陪伴的工作日日程">
</picture>

## 安装与新手引导

1. [下载 DMG](https://github.com/meteordu/bubuddy/releases/latest)，打开后把 bubuddy 拖进「应用程序」。安装包使用本地签名，尚未通过 Apple 公证。
2. 首次打开点「开始使用」。可以先跳过权限，到示例页点「试着润色」，离线看看效果。
3. 最后一步，点「设置陪伴」安排布布的一天，或点「打开 API 设置」接入云端模型或本机 Ollama。云端请求可能收费。

以后在「关于」里可以重看引导、检查更新。[查看详细步骤](./使用说明.md)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/onboarding-demo-dark.png">
  <img src="./images/onboarding-demo.png" width="720" alt="新手引导中的离线润色示例">
</picture>

## 数据与反馈

使用云端模型润色时，正文和补充要求会发给你选的服务商。历史自动保存默认关闭，开启后每条原文和结果会写入本机的 [JSONL 文件](./使用说明.md#润色历史)。

[提交反馈](https://github.com/meteordu/bubuddy/issues/new)时，请附上「关于」里的版本号、macOS 版本和复现步骤。用虚构的例子就好，请勿贴出私人消息或密钥。

本仓库提供安装包和文档，核心源码暂不公开。[版本记录](https://github.com/meteordu/bubuddy/releases) · [第三方许可](./licenses/)
