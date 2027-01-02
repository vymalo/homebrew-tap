cask "another-agentic" do
  version "0.84.0"

  on_arm do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.84.0/another-agentic_0.84.0_macos_arm64.dmg"
    sha256 "4577a0e8487892509889cbe40b6a42a4d96d213ba86f7d66d98765806b60236d"
  end

  on_intel do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.84.0/another-agentic_0.84.0_macos_x64.dmg"
    sha256 "d4dd3dbcc3c24a45bf2e53bca27066c45963ae67cf0b30d1ef7e1fce9f1be215"
  end

  name "another-agentic"
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/adam-gateway/adam-system"

  app "another-agentic.app"
end
