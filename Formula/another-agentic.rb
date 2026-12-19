class AnotherAgentic < Formula
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"
  depends_on :linux
  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.50.0/another-agentic_0.50.0_linux_x64.AppImage", using: :nounzip
    sha256 "cc6ba5f3a4050be5362832022b559ffde07927bb244d763271464ffe59802a47"
  end

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.50.0/another-agentic_0.50.0_linux_arm64.AppImage", using: :nounzip
    sha256 "aec1b129292eb5a454f10e97e89a4c31c743249a7c6c74e57ef1193f10fcb7f3"
  end
  license any_of: ["MIT", "Apache-2.0"]

  def install
    bin.install Dir["another-agentic_0.50.0_linux_*.AppImage"].first => "another-agentic"
    chmod 0755, bin/"another-agentic"
  end
end
