# MomentBackup Homebrew tap

Installs the signed, notarized MomentBackup app for Apple silicon Macs (macOS 11 or later)
from the same release host the app's updater uses.

```sh
brew install --cask momentbackup/tap/momentbackup
```

Upgrade with `brew upgrade --cask momentbackup`. Remove with `brew uninstall --cask momentbackup`;
add `--zap` to also delete local settings (backups on your own storage are never touched).

MomentBackup is a paid app with a 7-day free trial: https://momentbackup.com/pricing/
Support: https://momentbackup.com/support/
