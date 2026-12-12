cask "another-agentic" do
  version "0.40.0"

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.40.0/another-agentic_0.40.0_macos_arm64.dmg"
    sha256 "2080b37e7a4fe52a2467a9ab7bc38461b662e099018e405bf59923da3a405250"
  end

  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.40.0/another-agentic_0.40.0_macos_x64.dmg"
    sha256 "f5421ebb7c892495a92785306270915d72d1e09e4659b7ed516ffa4b02095566"
  end

  name "another-agentic"
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"

  app "another-agentic.app"
end
