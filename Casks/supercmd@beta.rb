cask "supercmd@beta" do
  version "2.0.4-beta.1"
  sha256 "da7a3c502fde23067ceb5d6427b7ad31b26ba8f18dfe75fda3078615115d429a"

  url "https://github.com/SuperCmdLabs/SuperCmd-v2-releases/releases/download/#{version}/SuperCmd.dmg"
  name "SuperCmd Beta"
  desc "Open Source, AI Native MacOS Launcher"
  homepage "https://supercmd.sh/"

  # Beta versions are GitHub prereleases, which the "latest" release skips.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-beta(?:\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  auto_updates true
  conflicts_with cask: "supercmd"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "SuperCmd.app"

  uninstall quit: "com.supercmd.SuperCmd"

  zap trash: [
    "~/Library/Application Support/com.supercmd.SuperCmd",
    "~/Library/Application Support/SuperCmd",
    "~/Library/Caches/com.supercmd.SuperCmd",
    "~/Library/HTTPStorages/com.supercmd.SuperCmd",
    "~/Library/Preferences/com.supercmd.SuperCmd.plist",
    "~/Library/Saved Application State/com.supercmd.SuperCmd.savedState",
  ]
end
