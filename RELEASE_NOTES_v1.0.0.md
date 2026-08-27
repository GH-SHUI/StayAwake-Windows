# StayAwake Windows v1.0.0

First public release.

## What it does

StayAwake Windows keeps your Windows PC awake while allowing the monitor to turn off. It is useful for long-running background work such as builds, downloads, data processing, AI tasks, scripts, and other jobs that should continue while you are away.

## Highlights

- Keep PC awake without forcing the display to stay on.
- Lock Windows and turn the display off with one button.
- Background work continues while the session is locked.
- Closing the utility restores normal Windows sleep behavior.
- No administrator privileges required.
- No network connection, telemetry, login, or API key required.
- MIT licensed.

## Download

For GitHub Releases, upload the release ZIP generated from this repository.

## Known limitations

- Manual Sleep/Hibernate/Shut down still stops background work.
- Network-dependent tasks can still fail if Wi-Fi/VPN disconnects.
- Laptop lid-close behavior is controlled separately by Windows.
- Some enterprise power policies may override application keep-awake requests.
