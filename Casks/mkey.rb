cask "mkey" do
  version "0.0.7"
  sha256 "02eb2f83a95b29a87db1bc49fdca21b5101024e9b732b972f63e6b813ce8a7be"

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
