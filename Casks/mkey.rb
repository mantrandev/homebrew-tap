cask "mkey" do
  version "0.0.8"
  sha256 "0d21826c794d6873e9dc4fc3bec27c60cdd839629c0d2b4f39d3b9f3cb3df936"

  url "https://github.com/mantrandev/Mkey/releases/download/v#{version}/Mkey-v#{version}.dmg"
  name "Mkey"
  desc "Minimal Vietnamese input method for macOS"
  homepage "https://github.com/mantrandev/Mkey"

  depends_on arch: :arm64
  depends_on macos: :ventura

  conflicts_with cask: [
    "mantrandev/tap/mkey-vni",
    "mantrandev/tap/mkey-telex",
  ]

  app "Mkey.app"

  zap trash: [
    "~/Library/Preferences/com.mantrandev.mkey.plist",
  ]
end
