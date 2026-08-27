# Privacy

StayAwake Windows is designed to work entirely locally.

The program does not:

- connect to external servers;
- collect telemetry;
- send analytics;
- require an account;
- read browser history;
- inspect documents or personal files;
- access API keys or credentials.

The program only uses Windows APIs needed to:
1. request that the system remain awake;
2. turn off the display;
3. lock the current Windows workstation.

An error log (`StayAwake_error.log`) may be created locally if the PowerShell script fails. It remains on the user's computer and is never transmitted anywhere by the program.
