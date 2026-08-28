# ClaudeNotify

A Claude Code plugin that plays a sound and sends a macOS notification when Claude Code finishes a task, requests permission, or is waiting for your input — so you can switch to another window and come back when you're needed.

[中文文档](README.zh-CN.md)

## Features

| Event | Trigger | Default sound |
|--------|---------|---------------|
| Task done | Claude finished the current task (Stop) | Glass |
| Needs confirmation | Claude requests permission for an action (PermissionRequest) | Funk |
| Waiting for input | Claude has been idle waiting for your input (Notification) | Ping |

Each trigger plays a sound and shows a macOS notification banner that includes the reason Claude needs you.

## Requirements

- macOS (the plugin uses `afplay` and `osascript`, both built into macOS)
- [Claude Code](https://claude.com/product/claude-code) installed
- Optional: [terminal-notifier](https://github.com/julienXX/terminal-notifier) (`brew install terminal-notifier`) for a better notification experience — the plugin falls back to native notifications if it's not installed

## Installation

Run the following commands in a Claude Code session.

**Step 1: Add the plugin marketplace**

```
/plugin marketplace add JayFang1993/ClaudeNotify
```

**Step 2: Install the plugin**

```
/plugin install claude-notify@claude-notify
```

**Step 3: Verify**

```
/plugin
```

You should see `claude-notify` listed as enabled.

Alternatively, install from the terminal (no Claude Code session needed):

```bash
claude plugin marketplace add JayFang1993/ClaudeNotify
claude plugin install claude-notify@claude-notify
```

No restart required — you'll hear the sound the next time a task finishes.

## Customizing sounds

You can override the sound for each event with environment variables. Values are macOS system sound names (without extension):

```bash
export CLAUDE_NOTIFY_SOUND_STOP="Hero"            # task done
export CLAUDE_NOTIFY_SOUND_PERMISSION="Sosumi"    # needs confirmation
export CLAUDE_NOTIFY_SOUND_NOTIFICATION="Tink"    # waiting for input
```

Built-in macOS sounds:

`Basso` `Blow` `Bottle` `Frog` `Funk` `Glass` `Hero` `Morse` `Ping` `Pop` `Purr` `Sosumi` `Submarine` `Tink`

Preview them yourself: `afplay /System/Library/Sounds/Hero.aiff`

## Uninstall

In a Claude Code session:

```
/plugin uninstall claude-notify
/plugin marketplace remove claude-notify
```

## How it works

The plugin registers three hooks via Claude Code's [hooks mechanism](https://docs.claude.com/en/docs/claude-code/hooks):

- `hooks/hooks.json` — declares the `Stop` / `PermissionRequest` / `Notification` events
- `hooks/notify.sh` — plays the sound (`afplay`) and sends the notification (`terminal-notifier` or `osascript`)

## License

MIT
