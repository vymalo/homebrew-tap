class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/vymalo/another-agentic-platform"
  version "0.24.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.24.1/aapctl_0.24.1_darwin_arm64.tar.gz"
      sha256 "62d07531005cd6f747d683367b031c650ad5695bfe998aad1dafaf1e63e2d2a1"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.24.1/aapctl_0.24.1_darwin_x86_64.tar.gz"
      sha256 "dbea8fe775718d6218a03e652c6503718f171797d6168915f7b3992405387a0a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.24.1/aapctl_0.24.1_linux_aarch64.tar.gz"
      sha256 "f27e9b74ccac7616e82f77165914b551174dd0058ca1b94a9a8b6f657e404136"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.24.1/aapctl_0.24.1_linux_x86_64.tar.gz"
      sha256 "449ba73f5ac5faac8129ea0c055fa8f008526f3d653550975eba9702d6e2b5eb"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
