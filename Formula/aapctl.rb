class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/vymalo/another-agentic-platform"
  version "0.17.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.17.1/aapctl_0.17.1_darwin_arm64.tar.gz"
      sha256 "ee5e91963010eaddc425f7597e0bfbb5ee6ca4b4625615705779129505ce2ca0"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.17.1/aapctl_0.17.1_darwin_x86_64.tar.gz"
      sha256 "4915a5e8af7f42e397e5afca59de8162b2cd3869d1ad8203a564a6f711bf8319"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.17.1/aapctl_0.17.1_linux_aarch64.tar.gz"
      sha256 "a747fee2e755fc3f61d36c7868249733b69d8462fc3b365409a5358ce5850767"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.17.1/aapctl_0.17.1_linux_x86_64.tar.gz"
      sha256 "7d34b7b21d80d08fe61abec8c09d42a7af0b6107aca6d0e1acc33909a7d11cde"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
