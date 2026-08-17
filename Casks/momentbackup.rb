cask "momentbackup" do
  version "1.0.17"
  sha256 "21b867a6ee5cbc922ebc63d7f7f1d4e78494f9780b4cb9bbd904588d2eb3bd7f"

  url "https://releases.momentbackup.com/v#{version}/MomentBackup_#{version}_aarch64.dmg"
  name "MomentBackup"
  desc "Personal backup and recovery with encrypted file history on your own storage"
  homepage "https://momentbackup.com/"

  livecheck do
    url "https://releases.momentbackup.com/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "MomentBackup.app"

  uninstall launchctl: [
              "com.momentbackup.scheduled-backup",
              "com.momentbackup.scheduled-image",
            ],
            quit:      "com.momentbackup.app"

  zap trash: [
    "~/Library/Application Support/MomentBackup",
    "~/Library/Application Support/com.momentbackup.app",
    "~/Library/Caches/com.momentbackup.app",
    "~/Library/Caches/momentbackup",
    "~/Library/Preferences/com.momentbackup.app.plist",
    "~/Library/Saved Application State/com.momentbackup.app.savedState",
    "~/Library/WebKit/com.momentbackup.app",
    "~/Library/WebKit/momentbackup",
  ]

  caveats <<~EOS
    The 7-day trial needs a free MomentBackup account (email only, no card).
    Your backups, encryption keys, and storage credentials never enter that account.
    Zapping removes local settings only; backups on your own storage are untouched.
  EOS
end
