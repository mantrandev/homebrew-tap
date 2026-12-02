class Mclmm < Formula
  desc "Lightweight macOS cleaner CLI (caches, Xcode, .build, brew, uninstall)"
  homepage "https://github.com/mantrandev/mclmm"
  url "https://github.com/mantrandev/mclmm/archive/refs/tags/v1.5.0.tar.gz"
  sha256 "0b8bef6a91b4db1779bf42e3ef21e59a7c77c5de61dfa0ac801aa3758797eede"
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
