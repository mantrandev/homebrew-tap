cask "mkey-telex" do
  version "0.0.8"
  sha256 "4d541ccaae11e5c136eaf65ed6aff7382a671ca94e160c82778f4f7bb19a3641"

  url "https://github.com/mantrandev/Mkey/releases/download/telex-v#{version}/Mkey-telex-v#{version}.dmg"
  name "Mkey Telex"
  desc "Minimal Vietnamese input method for macOS, Telex only"
  homepage "https://github.com/mantrandev/Mkey"

  depends_on arch: :arm64
  depends_on macos: :ventura

  conflicts_with cask: [
    "mantrandev/tap/mkey",
    "mantrandev/tap/mkey-vni",
  ]

  app "Mkey.app"

  zap trash: [
    "~/Library/Preferences/com.mantrandev.mkey.plist",
  ]
end
