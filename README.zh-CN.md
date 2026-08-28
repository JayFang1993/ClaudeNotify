# ClaudeNotify

一个 Claude Code 插件：当 Claude Code 完成任务、等待权限确认或等待你输入时，播放提示音并发送 macOS 系统通知。让你安心切到别的窗口干活，Claude 需要你时再回来。

[English](README.md)

## 功能

| 事件 | 触发时机 | 默认提示音 |
|------|---------|-----------|
| 任务完成 | Claude 完成了当前任务（Stop） | Glass |
| 等待确认 | Claude 请求执行需要授权的操作（PermissionRequest） | Funk |
| 等待输入 | Claude 空闲等待你输入超过 60 秒（Notification） | Ping |

每次触发会同时播放提示音并弹出 macOS 系统通知（横幅），通知内容包含具体等待原因。

## 系统要求

- macOS（插件依赖 `afplay` 和 `osascript`，均为系统自带）
- 已安装 [Claude Code](https://claude.com/product/claude-code)
- 可选：安装 [terminal-notifier](https://github.com/julienXX/terminal-notifier)（`brew install terminal-notifier`）以获得更好的通知体验，未安装时会自动回退到系统原生通知

## 安装

在 Claude Code 会话中执行以下命令。

**第 1 步：添加插件市场**

```
/plugin marketplace add JayFang1993/ClaudeNotify
```

**第 2 步：安装插件**

```
/plugin install claude-notify@claude-notify
```

**第 3 步：验证安装**

```
/plugin
```

在插件列表中看到 `claude-notify` 已启用（enabled）即安装成功。

也可以通过命令行安装（在终端中执行，无需进入 Claude Code 会话）：

```bash
claude plugin marketplace add JayFang1993/ClaudeNotify
claude plugin install claude-notify@claude-notify
```

安装完成后，无需重启，下一次任务完成时就能听到提示音了。

## 自定义提示音

通过环境变量可以替换每种事件的提示音，值为 macOS 系统声音文件名（不带扩展名）：

```bash
export CLAUDE_NOTIFY_SOUND_STOP="Hero"            # 任务完成
export CLAUDE_NOTIFY_SOUND_PERMISSION="Sosumi"    # 等待权限确认
export CLAUDE_NOTIFY_SOUND_NOTIFICATION="Tink"    # 等待输入
```

macOS 自带的可用声音：

`Basso` `Blow` `Bottle` `Frog` `Funk` `Glass` `Hero` `Morse` `Ping` `Pop` `Purr` `Sosumi` `Submarine` `Tink`

可以自己试听：`afplay /System/Library/Sounds/Hero.aiff`

## 卸载

在 Claude Code 会话中执行：

```
/plugin uninstall claude-notify
/plugin marketplace remove claude-notify
```

## 工作原理

插件通过 Claude Code 的 [hooks 机制](https://docs.claude.com/en/docs/claude-code/hooks) 注册了三个事件钩子：

- `hooks/hooks.json` — 声明 `Stop` / `PermissionRequest` / `Notification` 事件
- `hooks/notify.sh` — 播放声音（`afplay`）并发送通知（`terminal-notifier` 或 `osascript`）

## License

MIT
