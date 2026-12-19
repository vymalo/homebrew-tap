cask "another-agentic" do
  version "0.50.0"

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.50.0/another-agentic_0.50.0_macos_arm64.dmg"
    sha256 "d43361b74a7687bc6a23a35c0a354f35f658059a0a7309bc39cf02d38607231b"
  end

  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.50.0/another-agentic_0.50.0_macos_x64.dmg"
    sha256 "65f0781fd2f734960c745caad8c1253c664085986e0043a10558e7c07ecd079f"
  end

  name "another-agentic"
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"

  app "another-agentic.app"
end
