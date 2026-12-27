cask "momentbackup" do
  version "3.2.4"
  sha256 "77e3b83cbf211c3b33a5dbf3a9cefe2e9b3a44db9160534fc4240cd46225e749"

  url "https://releases.momentbackup.com/v#{version}/MomentBackup_#{version}_aarch64.dmg"
  name "MomentBackup"
  desc "Personal backup and recovery for files and full computer images"
  homepage "https://momentbackup.com/"

  livecheck do
    url "https://releases.momentbackup.com/latest-v2.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "MomentBackup.app"

  # An upgrade runs `uninstall` too, so removing the backup schedule belongs in `zap`.
  uninstall quit: "com.momentbackup.app"

  zap launchctl: [
        "com.momentbackup.scheduled-backup",
        "com.momentbackup.scheduled-image",
      ],
      trash:     [
        "~/Library/Application Support/com.momentbackup.app",
        "~/Library/Application Support/MomentBackup",
        "~/Library/Caches/com.momentbackup.app",
        "~/Library/Caches/momentbackup",
        "~/Library/Preferences/com.momentbackup.app.plist",
        "~/Library/Saved Application State/com.momentbackup.app.savedState",
        "~/Library/WebKit/com.momentbackup.app",
        "~/Library/WebKit/momentbackup",
      ]

  caveats <<~EOS
    MomentBackup requires macOS 12.3 or later on Apple silicon.
    If you upgraded from 2.0.1, open MomentBackup once: that sets your backup schedule again.
    The 7-day trial asks you to sign in with an email address (no card).
    Your backups, encryption keys, and storage credentials never enter that account.
    Zapping removes local settings only; backups on your own storage are untouched.
  EOS
end
