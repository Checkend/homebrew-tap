# Homebrew formula for Checkend/homebrew-tap, made from this template by
# scripts/homebrew-formula.sh <version> <checksums.txt>. Install: brew install checkend/tap/checkend
class Checkend < Formula
  desc "Command-line client for Checkend: stats, events, funnels and exports"
  homepage "https://github.com/Checkend/checkend-cli"
  version "1.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/Checkend/checkend-cli/releases/download/v1.1.0/ce_1.1.0_darwin_arm64.tar.gz"
      sha256 "c4cd9b080c8db9d8384c844bb9e0f1e74d77bc4bb88551443bd623d079b8b962"
    end
    on_intel do
      url "https://github.com/Checkend/checkend-cli/releases/download/v1.1.0/ce_1.1.0_darwin_amd64.tar.gz"
      sha256 "fd8c994af5516edd7921da3eab473ec160ef55921de4e4af2c55276e3dba049a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Checkend/checkend-cli/releases/download/v1.1.0/ce_1.1.0_linux_arm64.tar.gz"
      sha256 "a9d76d112245c7a4e46539e42ba2d03af09b632ed41012a1f1294a621991a7e6"
    end
    on_intel do
      url "https://github.com/Checkend/checkend-cli/releases/download/v1.1.0/ce_1.1.0_linux_amd64.tar.gz"
      sha256 "3e66cce6d4453245de4254fc4de26249c14b95186785c12102927f0069c4f6e1"
    end
  end

  def install
    bin.install "ce"
    bin.install_symlink "ce" => "checkend"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ce --version")
    assert_match "unknown command", shell_output("#{bin}/ce nosuch 2>&1", 2)
  end
end
