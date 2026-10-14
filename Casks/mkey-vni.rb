cask "mkey-vni" do
  version "0.0.7"
  sha256 "6db78bc79112da44b59c9bdf6a4bfa8427c9284c2bb25e41af492d40397aacbc"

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
