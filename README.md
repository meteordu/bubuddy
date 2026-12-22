<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy 图标">

# bubuddy

选中文字，按快捷键润色。平时，布布就在桌面上陪你打字。

**[下载 macOS 版](https://github.com/meteordu/bubuddy/releases/latest)** · [使用说明](./使用说明.md) · [English](./README.en.md) · [反馈](https://github.com/meteordu/bubuddy/issues)

Apple 芯片 Mac · macOS 13 或更新版本

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/welcome-dark.png">
  <img src="./images/welcome-light.png" width="840" alt="bubuddy 欢迎页，展示选中文字、润色预览和布布">
</picture>
</div>

## AI 润色

想回一条工作消息，可以先按平时说话的方式写。比如「那个，方案我尽量周五前发你，报价还得等供应商确认」，润色后可以写成「方案我会尽量在周五前发给你。报价还要等供应商确认。」周五是方案的时间，报价还没定。

- 在其他 App 里选中文字，按自定义快捷键。也可以把草稿粘到润色面板里。
- 常用方式有日常润色、精简压缩、翻译和提示词优化。每种方式可以单独设定改写力度和提示词。
- bubuddy 会核对识别出的数字、日期和限制条件。写回前若无法确认目标输入框，请按提示手动采用。

<img src="./images/polish.png" width="760" alt="AI 润色面板，显示原文、润色方式和修改力度">

## 桌宠陪伴

布布会跟着键盘和鼠标动作做出反应。你可以调大小和透明度，换造型，给不同日程场景配表情。在「桌宠 → 衣橱」里就能添加自己的 PNG 或 GIF。只想用桌宠的话，跳过模型配置即可。

## 新手引导

1. 从 Releases 下载 DMG，把 bubuddy 拖进「应用程序」。
2. 点「开始使用」。需要跨 App 快捷润色时，按引导开启输入监控和辅助功能。
3. 点「试着润色」看一条离线示例。这一步无需 API Key。
4. 要润色自己的文字，到「API 设置」连接云端服务商或本机 Ollama。随后打开「开始润色」试一段自己的草稿。

以后可以在「关于」重新打开引导。安装包采用本地签名，尚未通过 Apple 公证。

<img src="./images/onboarding-demo.png" width="760" alt="新手引导里的离线示例和试着润色按钮">

## 数据和反馈

使用云端模型时，发起润色会把正文和附加要求发送给你选的服务商。历史自动保存默认关闭，开启后，原文和结果留在本机。数据库位置可在「润色历史」里查看。[数据与操作说明](./使用说明.md#润色历史)

遇到问题时，可以在应用的「关于」里复制版本号。提供 macOS 版本、复现步骤和一段虚构示例即可。[提交反馈](https://github.com/meteordu/bubuddy/issues)

这个仓库发布安装包和文档。核心源码保持私有。[版本记录](https://github.com/meteordu/bubuddy/releases) · [第三方许可](./licenses/)
