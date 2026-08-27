# StayAwake Windows

A tiny open-source Windows utility that keeps the computer awake while still allowing the display to turn off. It can also lock Windows and then turn the display off while background tasks continue running.

一个轻量的 Windows 开源小工具：**防止电脑因空闲自动睡眠，同时允许屏幕熄灭**。还可以一键**锁屏并熄屏**，让后台任务继续运行。

## Features / 功能

- Keep Windows awake while the app is running / 程序运行期间保持 Windows 唤醒
- Allow the monitor to turn off normally / 屏幕仍可按系统设置自动熄灭
- Lock Windows and turn off the display / 一键锁屏并熄屏
- Background tasks continue after lock screen / 锁屏后后台任务继续运行
- Restore normal Windows sleep behavior after exit / 关闭程序后恢复正常睡眠行为
- No administrator privileges required / 不需要管理员权限
- Does **not** permanently change your Windows power plan / 不永久修改电源计划
- No network access, telemetry, account login, or API keys / 不联网、不遥测、不需要账号或 API Key
## Screenshot / 界面截图

![StayAwake Windows](screenshots/stayawake-main.webp)

## How it works / 工作原理

The utility uses Windows `SetThreadExecutionState` with:

- `ES_CONTINUOUS`
- `ES_SYSTEM_REQUIRED`

It intentionally does **not** set `ES_DISPLAY_REQUIRED`, so Windows is still allowed to power off the monitor.

The lock-and-screen-off action uses `LockWorkStation`, waits briefly for the lock screen to settle, and then sends a non-blocking monitor power-off message.

程序通过 Windows `SetThreadExecutionState` API 请求系统保持唤醒，但不请求屏幕持续点亮，因此显示器仍可熄灭。

## Quick start / 快速开始

1. Download or clone this repository.
2. Double-click `StayAwake.vbs`.
3. Leave the small control window open.
4. When leaving the computer, click **“锁屏并熄屏（推荐）”**.
5. Close the control window when you want Windows to return to its normal sleep behavior.

如果 `.vbs` 被系统策略拦截，可以双击：

`Start_Diagnostic.cmd`

诊断模式会保留 PowerShell 窗口，方便查看错误。

## Buttons / 按钮

- **仅关闭屏幕** — turns off the monitor without locking Windows.
- **锁屏并熄屏（推荐）** — locks Windows, waits about 1.5 seconds, then turns off the monitor.
- **退出并恢复正常** — exits the utility and clears its keep-awake request.

## Important notes / 注意事项

This utility prevents **automatic idle sleep only while it is running**.

It does **not** prevent:

- manually choosing Sleep / Hibernate / Shut down
- power loss
- network, Wi-Fi, or VPN disconnects
- laptop lid-close actions configured to sleep
- system policies that force sleep through other mechanisms

For laptops, if you want background tasks to continue with the lid closed, configure the Windows lid-close action separately.

## Privacy

StayAwake Windows:

- does not access personal files
- does not read browser data
- does not connect to the Internet
- does not collect telemetry
- does not require an account
- does not modify the Windows power plan permanently

See [PRIVACY.md](PRIVACY.md).

## Repository structure

```text
StayAwake-Windows/
├─ StayAwake.vbs
├─ Start_Diagnostic.cmd
├─ src/
│  └─ StayAwake.ps1
├─ screenshots/
├─ README.md
├─ PRIVACY.md
├─ CHANGELOG.md
├─ RELEASE_NOTES_v1.0.0.md
├─ LICENSE
└─ .gitignore
```

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1 or later
- .NET Framework components used by Windows Forms

No extra packages are required.

## Security note

PowerShell execution policy differs between systems. The provided launchers use `-ExecutionPolicy Bypass` **for this process only**. They do not permanently change the machine-wide PowerShell execution policy.

Review the source before running if you prefer.

## License

MIT License. See [LICENSE](LICENSE).
