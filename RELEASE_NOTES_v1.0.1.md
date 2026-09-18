# StayAwake Windows v1.0.1

This maintenance release improves display power-off reliability.

## Fixed
- Replaced asynchronous broadcast `PostMessage` screen-off handling with timeout-protected `SendMessageTimeout`.
- Reduced the chance of delayed monitor-off events after the app has already exited.
- Added explicit disposal of the WinForms keep-awake timer during shutdown.

## Behavior unchanged
- Prevents automatic idle sleep while running.
- Allows the display to turn off.
- Supports “仅关闭屏幕” and “锁屏并熄屏”.
- Clears the keep-awake request on exit.
- Does not permanently change the Windows power plan.

## Recommended verification
1. Start StayAwake.
2. Use “仅关闭屏幕”, wake the monitor with the mouse, then exit.
3. Continue normal computer use for at least 10 minutes and verify that no unexpected screen-off occurs.
4. Repeat with “锁屏并熄屏（推荐）”.
5. Confirm background tasks continue while locked and that normal Windows sleep behavior returns after exit.
