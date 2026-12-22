<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy app icon">

# bubuddy

Select a draft and press a shortcut to polish it. A little desktop pet keeps you company while you type.

**[Download for macOS](https://github.com/meteordu/bubuddy/releases/latest)** · [User guide](./guide.en.md) · [简体中文](./README.md) · [Feedback](https://github.com/meteordu/bubuddy/issues)

Apple silicon Mac · macOS 13 or later

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/welcome-dark.png">
  <img src="./images/welcome-light.png" width="840" alt="The bubuddy welcome screen, with selected text, a rewrite preview, and the desktop pet">
</picture>
</div>

## Polish a draft

Say you’re replying to a work message. “I’ll try to get the proposal to you by Friday. I’m still waiting on the supplier for a quote.” Friday is the target for the proposal. The quote is still pending. Those details should survive the rewrite.

- Select text in another app and use your shortcut, or paste the draft into bubuddy.
- Rewrite, shorten, translate, or clean up a prompt. Each mode has its own editing strength and prompt settings.
- Bubuddy checks numbers, dates, and conditions it can identify. If it can’t verify the target field, follow the prompt to use the result by hand.

<img src="./images/polish.png" width="760" alt="The editor showing the original text, rewrite mode, and editing strength">

## The desktop pet

Bubuddy reacts to your keyboard and mouse. Change its size, opacity, or outfit, and assign different reactions to scheduled scenes. You can add your own PNG or GIF in the wardrobe. Skip model setup if you’re here for the pet.

## First launch

1. Download the DMG from Releases and drag bubuddy into Applications.
2. Click Get Started (开始使用). For shortcuts in other apps, follow the prompts for Input Monitoring and Accessibility.
3. Click Try a Rewrite (试着润色) to see the offline example. It uses built-in text and needs no API key.
4. To polish your own draft, connect a cloud provider or local Ollama in API Settings (API 设置), then open the writing panel.

You can reopen the guide from About (关于). The screenshots show the Chinese interface. The installer is locally signed and has yet to receive Apple notarization.

<img src="./images/onboarding-demo.png" width="760" alt="The onboarding screen with an offline example and a Try a Rewrite button">

## Data and feedback

When you start a cloud rewrite, the provider you select receives the draft and extra instructions. Turning on rewrite history keeps drafts and results on your Mac. The history page shows the database path. [See the user guide](./guide.en.md#rewrite-history)

Use About to copy the app version when reporting a problem. Include your macOS version, steps to reproduce, and a made-up example if needed. [Report an issue](https://github.com/meteordu/bubuddy/issues)

This repository hosts installers and documentation. The core source code is private. [Release notes](https://github.com/meteordu/bubuddy/releases) · [Third-party notices](./licenses/)
