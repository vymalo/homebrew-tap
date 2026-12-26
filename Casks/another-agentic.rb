cask "another-agentic" do
  version "0.60.0"

  on_arm do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.60.0/another-agentic_0.60.0_macos_arm64.dmg"
    sha256 "3747638e42174451cd650c25e838edc5fa0291a8047121c0d2b1c7277c60a77b"
  end

  on_intel do
    url "https://github.com/vymalo/another-agentic-system/releases/download/v0.60.0/another-agentic_0.60.0_macos_x64.dmg"
    sha256 "241e3c1da91bf7849a5057390f855c7ffd0fc69ef1b334c38fe5247b35b48866"
  end

  name "another-agentic"
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/vymalo/another-agentic-system"

  app "another-agentic.app"
end
