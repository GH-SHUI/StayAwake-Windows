# Changelog

All notable changes to this project are documented here.

## [1.0.1] - 2026-09-18

### Fixed
- Replaced asynchronous `PostMessage + HWND_BROADCAST` monitor power-off with timeout-protected `SendMessageTimeout`.
- Reduced the risk of delayed screen-off events appearing after StayAwake exits.
- Added explicit timer disposal during form close.
- Kept the existing keep-awake behavior and did not modify Windows power plans.

## [1.0.0] - 2026-08-28

First public release.

### Added
- Keep-awake mode using `SetThreadExecutionState`.
- Display can still turn off normally.
- Manual "turn off display" button.
- "Lock and turn off display" workflow.
- Automatic restoration of normal sleep behavior when the program exits.
- Hidden VBS launcher.
- Diagnostic CMD launcher.
- Local error logging.
- Chinese user interface.
- English/Chinese README and privacy documentation.

### Pre-release development history
- v1: initial keep-awake prototype.
- v2: changed monitor power-off handling from blocking `SendMessage` to non-blocking `PostMessage`.
- v3: added lock-screen workflow.
- v3.1: simplified the lock workflow and added diagnostics.
- v3.2: fixed a PowerShell parser issue caused by typographic quotation marks.
- v3.3: generalized product wording and removed application-specific branding.
