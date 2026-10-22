class Mclmm < Formula
  desc "Lightweight macOS cleaner CLI (caches, Xcode, .build, brew, uninstall)"
  homepage "https://github.com/mantrandev/mclmm"
  url "https://github.com/mantrandev/mclmm/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "a35424ec5bcb969d255e8a05e5530280c4b7b3aafaf535c527ced12a1815d984"
  license "MIT"

  def install
    bin.install "mclmm"
    %w[storage scan xcode cache js android clean app-list uninstall].each do |s|
      bin.install_symlink "mclmm" => "mclmm-#{s}"
    end
  end

  test do
    assert_match "mclmm", shell_output("#{bin}/mclmm --help")
  end
end
