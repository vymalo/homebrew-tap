class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/vymalo/another-agentic-platform"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.1/aapctl_0.6.1_darwin_arm64.tar.gz"
      sha256 "120885b43398f7eb5a50b18d6397dc4f80f58501168b4472d27ec12d3e04eb17"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.1/aapctl_0.6.1_darwin_x86_64.tar.gz"
      sha256 "59bf05ca40ce60847e6b36cf9c73d08b693cfe56fbd5db787cf5203dca22397c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.1/aapctl_0.6.1_linux_aarch64.tar.gz"
      sha256 "737ebdab8c338fefe615a62167f403f8f58538d70ba89a853a162d8bfcb20fe6"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.1/aapctl_0.6.1_linux_x86_64.tar.gz"
      sha256 "27064901e70221972b124004f48510155ff0fcc4a5ddb758cbd9e70ea517c1a5"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
