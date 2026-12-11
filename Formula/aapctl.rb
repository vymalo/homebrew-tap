class Aapctl < Formula
  desc "Command line of another-agentic-platform"
  homepage "https://github.com/vymalo/another-agentic-platform"
  version "0.12.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.12.0/aapctl_0.12.0_darwin_arm64.tar.gz"
      sha256 "2c24e94ab7f914e764724ae8ce717022b3af5a7ce073111ed858d6f95577bdab"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.12.0/aapctl_0.12.0_darwin_x86_64.tar.gz"
      sha256 "000e3b5115b202f3b959a25963200acae2bb738f4740048060c147b1918e5cfa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.12.0/aapctl_0.12.0_linux_aarch64.tar.gz"
      sha256 "3066f84426ea1ae6cf6cdb3cda429ecd221bbe6878db0781bbfea9bea16889c3"
    end

    on_intel do
      url "https://github.com/vymalo/another-agentic-platform/releases/download/v0.12.0/aapctl_0.12.0_linux_x86_64.tar.gz"
      sha256 "2ed4ae99b7ed317bd31c2debb655d60523f98e344b1eb3125811c1049fa54317"
    end
  end

  def install
    bin.install "aapctl"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aapctl --version")
  end
end
