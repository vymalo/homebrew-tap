class AnotherAgentic < Formula
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"
  depends_on :linux
  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.40.0/another-agentic_0.40.0_linux_x64.AppImage", using: :nounzip
    sha256 "ccbce29a5b0540ea5e1acc66f7dc7481ab41178877f0f724875ebb60095698dd"
  end

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.40.0/another-agentic_0.40.0_linux_arm64.AppImage", using: :nounzip
    sha256 "db443a1c9503a86c9d1fbf6da53c872ee3e969a13b9930d4c7749ec447d4c7b6"
  end
  license any_of: ["MIT", "Apache-2.0"]

  def install
    bin.install Dir["another-agentic_0.40.0_linux_*.AppImage"].first => "another-agentic"
    chmod 0755, bin/"another-agentic"
  end
end
