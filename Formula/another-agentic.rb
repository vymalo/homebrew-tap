class AnotherAgentic < Formula
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"
  depends_on :linux
  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.60.0/another-agentic_0.60.0_linux_x64.AppImage", using: :nounzip
    sha256 "ed4c09d25f3e8ee0003da0d5a6a6e8f718b250f49bd85b68c37d2eb1c8e2f5f1"
  end

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.60.0/another-agentic_0.60.0_linux_arm64.AppImage", using: :nounzip
    sha256 "1773f6c581dc6396deb2d631675d67ee164794f66bf1952e2fa6964086fed523"
  end
  license any_of: ["MIT", "Apache-2.0"]

  def install
    bin.install Dir["another-agentic_0.60.0_linux_*.AppImage"].first => "another-agentic"
    chmod 0755, bin/"another-agentic"
  end
end
