cask "supercmd" do
  version "2.0.3"
  sha256 "19f5427b9742e8f9405374647cb75359bc073405834a0cea5270624d7b70ce82"

  url "https://github.com/SuperCmdLabs/SuperCmd-v2-releases/releases/download/#{version}/SuperCmd.dmg"
  name "SuperCmd"
  desc "Open Source, AI Native MacOS Launcher"
  homepage "https://supercmd.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "supercmd@beta"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SuperCmd.app"

  uninstall quit: "com.supercmd.SuperCmd"

  zap trash: [
    "~/Library/Application Support/com.supercmd.app",
    "~/Library/Application Support/com.supercmd.SuperCmd",
    "~/Library/Application Support/SuperCmd",
    "~/Library/Caches/com.supercmd.app",
    "~/Library/Caches/com.supercmd.app.ShipIt",
    "~/Library/Caches/com.supercmd.SuperCmd",
    "~/Library/HTTPStorages/com.supercmd.app",
    "~/Library/HTTPStorages/com.supercmd.SuperCmd",
    "~/Library/Logs/SuperCmd",
    "~/Library/Preferences/com.supercmd.app.plist",
    "~/Library/Preferences/com.supercmd.SuperCmd.plist",
    "~/Library/Saved Application State/com.supercmd.app.savedState",
    "~/Library/Saved Application State/com.supercmd.SuperCmd.savedState",
  ]
end
