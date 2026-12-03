class Mclmm < Formula
  desc "Lightweight macOS cleaner CLI (caches, Xcode, .build, brew, uninstall)"
  homepage "https://github.com/mantrandev/mclmm"
  url "https://github.com/mantrandev/mclmm/archive/refs/tags/v1.6.0.tar.gz"
  sha256 "fc564b722aa6bf5d0ed7b8ba39de8e94ed4bc67fa47ecf6641f112ea7fd31fff"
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
