# Contributing

Contributions are welcome.

Please keep the project lightweight and local-first.

Before submitting a change:

1. Avoid adding telemetry or unnecessary network access.
2. Avoid requiring administrator privileges unless absolutely necessary.
3. Preserve the core behavior: keep the system awake while allowing the display to turn off.
4. Test both normal exit and lock-screen behavior.
5. Update `CHANGELOG.md` for user-visible changes.

Bug reports should include:
- Windows version
- PowerShell version
- exact steps to reproduce
- any local `StayAwake_error.log` output (after removing personal paths if desired)
