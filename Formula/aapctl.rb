class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/vymalo/another-agentic-platform"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.0/aapctl_0.6.0_darwin_arm64.tar.gz"
      sha256 "3e49d3788aa3970a4df1956baf079c1d47aec3c0418f2b4819b6c05272dfe480"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.0/aapctl_0.6.0_darwin_x86_64.tar.gz"
      sha256 "8d6a47383727995d44c4c365277dc52da40fd14dbbc99391a459b5ce42183bde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.0/aapctl_0.6.0_linux_aarch64.tar.gz"
      sha256 "e6b87b7ee770ce8423f8e11f7f4246d8007f2bc0c8a07eea82e150f981c7b256"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.6.0/aapctl_0.6.0_linux_x86_64.tar.gz"
      sha256 "4f8c4934bf4b09c818ecfbda5a9ec2514c32f289266187dfda6a85b8b6272c90"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
