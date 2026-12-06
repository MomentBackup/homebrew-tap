cask "momentbackup" do
  version "2.0.1"
  sha256 "da35eb89990ab998ab5694aef0c275ef6e6f9ebaa2b5eae96acd3ef5f87c5f87"

  url "https://releases.momentbackup.com/v#{version}/MomentBackup_#{version}_aarch64.dmg"
  name "MomentBackup"
  desc "Personal backup and recovery with encrypted file versions on your own storage"
  homepage "https://momentbackup.com/"

  livecheck do
    url "https://releases.momentbackup.com/latest-v2.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "MomentBackup.app"

  uninstall launchctl: [
              "com.momentbackup.scheduled-backup",
              "com.momentbackup.scheduled-image",
            ],
            quit:      "com.momentbackup.app"

  zap trash: [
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
    MomentBackup 2.0 requires macOS 12.3 or later on Apple silicon.
    The 7-day trial asks you to sign in with an email address (no card).
    Your backups, encryption keys, and storage credentials never enter that account.
    Zapping removes local settings only; backups on your own storage are untouched.
  EOS
end
