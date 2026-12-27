<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy 图标">

# bubuddy

选中文字即可润色。布布在桌面上陪你打字，按日程换表情。

**[下载 macOS 版](https://github.com/meteordu/bubuddy/releases/latest)** · [使用说明](./使用说明.md) · [English](./README.en.md) · [反馈](https://github.com/meteordu/bubuddy/issues)

当前版本 0.2.122 · Apple 芯片 Mac · macOS 13 或更新版本

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/welcome-dark.png">
  <img src="./images/welcome-light.png" width="680" alt="bubuddy 欢迎页，展示选中文字、润色预览和布布">
</picture>
</div>

## 从右键菜单快速润色

选中文字后，右键点击布布或菜单栏图标，点第一项即可按默认方式润色。展开「润色设置」，可以直接点选默认方式或调整力度，勾号标出当前选项。

<picture>
  <source media="(prefers-reduced-motion: reduce)" srcset="./images/polish-menu-v0.2.122.png">
  <img src="./images/polish-menu-demo.gif" width="660" alt="动画演示在润色设置里选择精简压缩，再选择深度精简">
</picture>

## 对照原文，采用满意的结果

> 原文　那个，方案我尽量周五前发你，报价还得等供应商确认。
>
> 润色　方案我会尽量在周五前发给你。报价还需等供应商确认。

也可以按快捷键润色选中的文字，或把草稿粘到润色面板。日常润色、精简压缩、翻译和提示词优化各有独立的力度设置。

bubuddy 会核对识别出的数字、日期和限制条件。你可以在预览里对照原文，选用满意的结果。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/polish-dark.png">
  <img src="./images/polish.png" width="720" alt="AI 润色面板与修改力度">
</picture>

## 桌宠陪伴

### 跟着你打字

你按下哪个键，桌宠就伸手敲对应的键帽。在「桌宠」里可以调大小、键盘方向和音效。

<picture>
  <source media="(prefers-reduced-motion: reduce)" srcset="./images/typing-poster.png">
  <img src="./images/typing-demo.gif" width="650" alt="桌宠左右手随按键移动，键帽弹起并带有光束">
</picture>

### 给桌宠换个造型

进入「陪伴 → 表情库」，双击想用的造型。点「新增表情」可以导入自己的 PNG 或 GIF。

<picture>
  <source media="(prefers-reduced-motion: reduce)" srcset="./images/wardrobe-poster.png">
  <img src="./images/wardrobe-demo.gif" width="700" alt="在表情库双击围巾和贝雷帽造型，左侧桌宠随选择更换外观">
</picture>

### 按日程切换表情

上午陪你工作，中午换成吃饭的表情，周末另排一张时间表。在「陪伴」里选一个预设，再按时段调整布布的动作。

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/companion-dark.png">
  <img src="./images/companion.png" width="720" alt="桌宠陪伴的工作日日程">
</picture>

## 安装与新手引导

1. [下载 DMG](https://github.com/meteordu/bubuddy/releases/latest)，打开后把 bubuddy 拖进「应用程序」。
2. 首次打开点「开始使用」。到示例页点「试着润色」，用内置草稿试一次。
3. 最后一步，点「设置陪伴」安排布布的一天，或点「打开 API 设置」接入云端模型或本机 Ollama。

已经安装 bubuddy？打开「关于 → 检查更新」即可安装新版。[查看详细步骤](./使用说明.md)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/onboarding-demo-dark.png">
  <img src="./images/onboarding-demo.png" width="720" alt="新手引导中的离线润色示例">
</picture>

## 数据与反馈

使用云端模型润色时，正文和补充要求会发给你选的服务商。在「润色历史」开启自动保存后，原文和结果会保存在本机。

[提交反馈](https://github.com/meteordu/bubuddy/issues/new)时，请附上「关于」里的版本号、macOS 版本和复现步骤。附一段虚构的示例文字，方便复现。

[最新发行版与校验值](https://github.com/meteordu/bubuddy/releases/latest) · [第三方许可](./licenses/)
