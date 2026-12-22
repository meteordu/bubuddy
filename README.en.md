<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy app icon">

# bubuddy

Select a draft and press a shortcut to polish it. A little desktop pet keeps you company while you type.

**[Download for macOS](https://github.com/meteordu/bubuddy/releases/latest)** · [User guide](./guide.en.md) · [简体中文](./README.md) · [Feedback](https://github.com/meteordu/bubuddy/issues)

Apple silicon Mac · macOS 13 or later

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/welcome-dark.png">
  <img src="./images/welcome-light.png" width="680" alt="The bubuddy welcome screen, with selected text, a rewrite preview, and the desktop pet">
</picture>
</div>

## AI writing

Select a rough draft in another app and press your shortcut, or paste it into the writing panel. Choose how much to change, from fixing typos to rewriting a paragraph. You can also shorten a message, translate it, or turn it into a prompt.

bubuddy checks the numbers, dates and conditions it recognizes. If it can’t verify the destination field, review the result and paste it yourself.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/polish-dark.png">
  <img src="./images/polish.png" width="720" alt="AI writing panel">
</picture>

## Desktop companion

Set a weekday schedule for work, lunch and breaks. Switch to a different one on weekends. Your pet can react to typing and mouse clicks, wear a different outfit, or use a PNG or GIF you add to the wardrobe. You can use the pet without a model or an API key.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/companion-dark.png">
  <img src="./images/companion.png" width="720" alt="Weekday schedule">
</picture>

## Install and get started

1. [Download the DMG](https://github.com/meteordu/bubuddy/releases/latest), open it and drag bubuddy into Applications. The app is locally signed and hasn’t been notarized by Apple.
2. Click Get Started (开始使用). You can skip permissions and try the offline writing example first.
3. Choose Set up Companion (设置陪伴) for the pet or API Settings (打开 API 设置) to connect a cloud provider or local Ollama. Cloud requests may incur charges.

Reopen the guide or check for updates in About (关于). The interface is in Chinese. [Step-by-step guide](./guide.en.md)

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/onboarding-demo-dark.png">
  <img src="./images/onboarding-demo.png" width="720" alt="Offline example">
</picture>

## Privacy and feedback

Cloud rewrites send the draft and your instructions to the provider you choose. Automatic history is off by default. If enabled, each draft and result is saved in a local [JSONL file](./guide.en.md#rewrite-history).

[Report a problem](https://github.com/meteordu/bubuddy/issues/new) with your app and macOS versions, the steps you took and a fictional example. Please leave out private text and keys.

This repository hosts installers and documentation. The core source code is private. [Release notes](https://github.com/meteordu/bubuddy/releases) · [Third-party notices](./licenses/)
