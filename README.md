# Homebrew packages of allamiro

```bash
brew install allamiro/tap/syslog2cef
```

To use the short name instead, add this tap once:

```bash
brew tap allamiro/tap
brew trust --tap allamiro/tap
brew install syslog2cef
```

| Formula | What it is |
| --- | --- |
| [syslog2cef](https://github.com/allamiro/syslog2cef) | Converts syslog to CEF, the event format of ArcSight and other SIEMs. The command is `syslogcef`. |

Update with `brew upgrade syslog2cef`. New releases arrive here within a few
hours: a workflow looks for them on PyPI, installs and tests them on macOS and
Linux, and then changes the formula.

Report problems in the [syslog2cef repository](https://github.com/allamiro/syslog2cef/issues).
