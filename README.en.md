<div align="center">
<img src="./images/app-icon.png" width="96" alt="bubuddy app icon">

# Bubuddy — macOS Desktop Pet, AI Prompt Optimizer & Writing Assistant

Bubuddy is a macOS desktop app uniting an AI writing assistant, a desktop pet (布布), a keyboard companion, and schedule-based expression management. Select any draft, press a hotkey, and use one-click actions to polish, rewrite, shorten, translate, or improve prompts inside your workflow.

**[Download for macOS](https://github.com/meteordu/bubuddy/releases/latest)** · **[China Fast Mirror](https://edgeone.gh-proxy.org/https://github.com/meteordu/bubuddy/releases/download/v0.2.130/bubuddy_0.2.130_aarch64.dmg)** · [Website](https://meteordu.github.io/bubuddy/) · [User guide](./guide.en.md) · [简体中文](./README.md) · [Feedback](https://github.com/meteordu/bubuddy/issues)

Current version 0.2.130 · Download: about 33.5 MiB · Apple silicon Mac · macOS 13 or later

</div>

## Rewrite from the right-click menu

Select text, then right-click the pet or the menu bar icon. The first item runs your default rewrite. Open 润色设置, move to a rewrite mode, and choose a strength from its submenu. This saves both choices together. A checkmark shows the current strength.

## Review changes before using the result

Select a rough draft in another app and press your shortcut, or paste it into the writing panel. Choose how much to change, from fixing typos to rewriting a paragraph. You can also shorten a message, translate it, or turn it into a prompt.

bubuddy checks the numbers, dates and conditions it recognizes. Review the result alongside the original and keep the edits you want.

## Desktop companion

The installer includes the complete character library, 60 outfits, companion scenes, and keyboard sounds. Compact WebP encoding and shared storage for duplicates shrink the DMG from 97 MiB to about 33 MiB while keeping every asset offline-ready.

### Watch it type with you

The pet reaches for the same key you press. In Desktop Pet (桌宠), adjust its size, keyboard direction, and key sounds.

### Change its outfit

Open Companion (陪伴) → Reactions Library (表情库), then double-click an outfit. Choose Add Reaction (新增表情) to import a PNG or GIF.

### Give it a schedule

Choose a weekday or weekend preset and set an activity for each time slot, from work to lunch and breaks.

## Install with an AI Agent

Send this sentence to your AI coding assistant (Claude Code, Cursor, Codex, Antigravity, etc.):

> Read the AI Agent install guide at `https://github.com/meteordu/bubuddy`, check if my Mac is compatible, and install bubuddy for me.

**Instructions for AI Agents**:

1. **Requirements**: Apple silicon (`arm64`) Mac running macOS 13.0 or later.
2. **Download & install**: Fetch and run [`install.sh`](./install.sh) from this repository (built-in multi-mirror acceleration with automatic fallback to GitHub Releases, strict independent `SHA256SUMS` verification, DMG mount, and install to `/Applications/bubuddy.app`):
   ```bash
   (curl -fsSL https://cdn.jsdelivr.net/gh/meteordu/bubuddy@main/install.sh \
     || curl -fsSL https://edgeone.gh-proxy.org/https://raw.githubusercontent.com/meteordu/bubuddy/main/install.sh \
     || curl -fsSL https://raw.githubusercontent.com/meteordu/bubuddy/main/install.sh) \
     -o /tmp/bubuddy-install.sh
   bash /tmp/bubuddy-install.sh --check
   bash /tmp/bubuddy-install.sh
   ```
   Optional: set `BUBUDDY_DIRECT=1` to download directly from GitHub, or `BUBUDDY_MIRROR_BASE=<mirror-url>` for a custom mirror.
3. **Post-install note for the user**: The app is locally self-signed and not Apple-notarized. Do not strip macOS quarantine flags silently; tell the user to open `/Applications/bubuddy.app` and allow it in **System Settings → Privacy & Security → Open Anyway** if prompted.

## Install and get started

1. [Download the DMG](https://github.com/meteordu/bubuddy/releases/latest), open it and drag bubuddy into Applications.
2. Click Get Started (开始使用). Try a Rewrite runs the example with a built-in draft.
3. Choose Set up Companion (设置陪伴) for the pet or API Settings (打开 API 设置) to connect a cloud provider or local Ollama.

If you have 0.2.124 or earlier, replace the app once using the DMG. In newer versions, About (关于) checks automatically and shows an update button when a release is available. [Step-by-step guide](./guide.en.md)

## Privacy and feedback

Cloud rewrites send the draft and your instructions to the provider you choose. Enable automatic saving in Rewrite History to keep drafts and results on your Mac.

[Report a problem](https://github.com/meteordu/bubuddy/issues/new) with your app and macOS versions, the steps you took and a fictional example.

[Latest release and checksums](https://github.com/meteordu/bubuddy/releases/latest) · [Third-party notices](./licenses/)
