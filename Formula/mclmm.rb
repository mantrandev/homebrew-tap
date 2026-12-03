class Mclmm < Formula
  desc "Lightweight macOS cleaner CLI (caches, Xcode, .build, brew, uninstall)"
  homepage "https://github.com/mantrandev/mclmm"
  url "https://github.com/mantrandev/mclmm/archive/refs/tags/v1.7.0.tar.gz"
  sha256 "d263ad06292240914b675e3e703fe69dda60718c724071345de3c65d04a64851"
  license "MIT"

  def install
    bin.install "mclmm"
    %w[storage scan xcode cache tmp js android clean app-list uninstall].each do |s|
      bin.install_symlink "mclmm" => "mclmm-#{s}"
    end
  end

  test do
    assert_match "mclmm", shell_output("#{bin}/mclmm --help")
  end
end
