cask "mkey-telex" do
  version "0.0.7"
  sha256 "f2f8e7b5fcd6fd33dce007141ec7af66b0a3b668cb37b5dfd33854a0b184c272"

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
