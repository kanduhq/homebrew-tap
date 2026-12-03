class Kandu < Formula
  desc "Work with Kandu boards, cards and pages from the terminal"
  homepage "https://github.com/kanduhq/cli"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/kanduhq/cli/releases/download/v0.1.0/kandu_darwin_arm64.tar.gz"
      sha256 "9d816c3ffb20672f7f0b5c5f6c82b8d779256c01308f317b5bf48c685c7397a6"
    end
    on_intel do
      url "https://github.com/kanduhq/cli/releases/download/v0.1.0/kandu_darwin_amd64.tar.gz"
      sha256 "cabd9762b1bfe125c7d1666dcc27766df3e9504c013e225f9cdd50df3d3eb5e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kanduhq/cli/releases/download/v0.1.0/kandu_linux_arm64.tar.gz"
      sha256 "883253390eea78347759fdb3b49c06f6bd7e7bda5efa901f8e0bb3b5c7911039"
    end
    on_intel do
      url "https://github.com/kanduhq/cli/releases/download/v0.1.0/kandu_linux_amd64.tar.gz"
      sha256 "3d23c52fee279b33ebc2852d0c97b7169adfd3e8f753ca024b59a15499dc307b"
    end
  end

  def install
    bin.install "kandu"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kandu version")
  end
end
