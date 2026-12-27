# Bubuddy user guide

[Back to the README](./README.en.md) · [简体中文](./使用说明.md)

The screenshots show the app’s Chinese interface. Chinese menu labels are included below so you can find the same controls.

## Install

Download the DMG from [Releases](https://github.com/meteordu/bubuddy/releases/latest), open it, and drag bubuddy into Applications. You’ll need an Apple silicon Mac (M series) on macOS 13 or later. The app is locally signed and Apple notarization is pending. If macOS flags the developer, check where you downloaded the file before following the system prompt.

If you have 0.2.124 or earlier, quit bubuddy, download the latest DMG, and drag bubuddy into Applications. Choose Replace to upgrade while keeping your settings and personal artwork.

Starting with 0.2.125, About (关于) checks automatically and shows an Update to button (更新至) when a release is available. Open it and choose Download and Update. After the update installs, choose Reopen.

The last page of the welcome guide lets you open API Settings (打开 API 设置) or Set up Companion (设置陪伴). Both are optional.

## Rewrite a first draft

1. On first launch, choose Get Started (开始使用). On the sample screen, click Try a Rewrite (试着润色) to see an example. The demo uses built-in text and works offline. You can reopen it from About (关于) using the guide button.
2. Open AI Writing (AI 润色) → API Settings (API 设置). For a cloud model, choose a provider, enter your API key, and select a model that generates text. You can also add a custom endpoint that uses the OpenAI or Anthropic protocol. For Ollama, start the local service and download a text model first.
3. Back in AI Writing, click Start Writing (开始润色) and paste in a draft. The everyday rewrite (日常润色) and standard level (标准润色) are good starting points.
4. Compare the result with the original. You can keep individual edits or click Copy This Result (复制此结果).

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/polish-dark.png">
  <img src="./images/polish.png" width="720" alt="AI writing panel">
</picture>

Everyday rewrites, shorter rewrites, translation, and prompt editing each have their own editing strength. For translation, pick the output language. For prompt editing, you can supply context for the current task under Additional Instructions (补充要求).

## Rewrite in another app

Set a key combination or a modifier double-tap at the top of Custom Settings (自定义设置). Follow the in-app instructions to enable Input Monitoring and Accessibility. Select text in the app you’re writing in, then use your shortcut. You can also paste the draft into bubuddy’s own editor.

You can also right-click the pet or the menu bar icon, then choose the first item, marked （默认）. Open 润色设置, move to a rewrite mode, then choose its strength from the submenu. This saves the mode and strength together. A checkmark shows the current strength.

If bubuddy can’t read the selection, try selecting the text again or enter it by hand. Bubuddy checks numbers, dates, and conditions it can identify. If it detects a change to protected text, it blocks the result. If it can’t verify the target field, follow the prompt to adopt the result by hand. If the app says that paste was sent or that replacement couldn’t be verified, check the original field before trying again.

Whole-field rewriting (未选中文字时润色整个输入框) is off by default. If you enable it, the entire verified input field is sent to the model when you have no selection. With a selection, only the selected text is processed.

## Prompts and terms to keep

In Custom Settings (自定义设置), edit prompts for each rewrite mode and strength. You can view the previous prompt, restore the default, or set a shortcut for a single mode.

To keep a product name or term as written, open Start Writing (开始润色) → Additional Instructions (补充要求) → Protect Terms (保护专有名词) and enter one term per line. Bubuddy replaces matches in the draft with placeholders and restores them after the rewrite. If the app flags those terms in a template, variable, or extra instruction, remove them from that field and try again.

## Desktop pet

The installer includes the character artwork, outfits, companion scenes, typing animation, and keyboard sounds. Lossless compression keeps all materials in the installer. Open Companion (陪伴) to choose what to use.

In Companion (陪伴), choose Weekday (工作日) or Weekend (周末). Click Edit (编辑) beside a time slot to choose what your pet does.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="./images/companion-dark.png">
  <img src="./images/companion.png" width="720" alt="Weekday schedule">
</picture>

You can skip model setup if you just want the pet. In Desktop Pet (桌宠), adjust its size, opacity, keyboard and mouse reactions, and sound. If its schedule, outfit, and input reactions are all off, the pet hides. You can reopen settings from the menu bar.

Go to Desktop Pet (桌宠) → Wardrobe (衣橱) → Add Companion Reactions (新增陪伴表情). Pick a scene, click Add Reaction (新增表情), and choose a PNG or GIF up to 16 MB. This adds the image to the library and uses it for that scene. You can also pick an image you’ve already added.

## Rewrite history

Automatic saving is off by default. Enable it in Rewrite History (润色历史) if you want to keep drafts and results. Each line of the local JSONL file contains a draft, the result and metadata in plain text. The history page shows the file location, normally

`~/Library/Application Support/bubu-pet/polish-saved.jsonl`

On upgrade, bubuddy imports existing history once. Old SQLite and JSON files remain as backups. Clearing history affects the current JSONL file only. Keep all copies private.

Press Shift-Command-G in Finder and paste the parent directory to find the file. Turning off automatic saving keeps existing entries. You can delete one entry or clear the entire history. Clearing the history also removes entries outside the current search.

## Requests and billing

With a cloud model, the provider you select receives the draft and any extra instructions when you start a rewrite. Connection tests also make a request. Both may incur charges. The usage screen covers the current session. Check your provider for the bill. The API key is stored in the local config file, so keep that file and its backups private.

A longer draft may take several requests. If you stop, a request that’s already been sent may still finish and incur a charge. If you retry within ten minutes in the same session with the same draft and settings, bubuddy can reuse completed sections.

## Feedback

Look up the app version in About (关于) and include your macOS version and the steps to reproduce the issue. A made-up example is enough. [Report an issue](https://github.com/meteordu/bubuddy/issues)
