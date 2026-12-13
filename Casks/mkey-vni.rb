cask "mkey-vni" do
  version "0.0.8"
  sha256 "7c2fa2667dc6623a626d21482bb2c5d5a697bc06de1d0baac90d9885c7a6ab67"

  url "https://github.com/mantrandev/Mkey/releases/download/vni-v#{version}/Mkey-vni-v#{version}.dmg"
  name "Mkey VNI"
  desc "Minimal Vietnamese input method for macOS, VNI only"
  homepage "https://github.com/mantrandev/Mkey"

  depends_on arch: :arm64
  depends_on macos: :ventura

  conflicts_with cask: [
    "mantrandev/tap/mkey",
    "mantrandev/tap/mkey-telex",
  ]

  app "Mkey.app"

  zap trash: [
    "~/Library/Preferences/com.mantrandev.mkey.plist",
  ]
end
