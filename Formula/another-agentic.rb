class AnotherAgentic < Formula
  desc "Desktop chat for another-agentic-system"
  homepage "https://github.com/adam-gateway/adam-system"
  depends_on :linux
  on_intel do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.84.0/another-agentic_0.84.0_linux_x64.AppImage", using: :nounzip
    sha256 "38cfb3a3e003eb4a94a2294cff1839c0e2f9f6d723b08eecbb903598adf6e1e6"
  end

  on_arm do
    url "https://github.com/adam-gateway/adam-system/releases/download/v0.84.0/another-agentic_0.84.0_linux_arm64.AppImage", using: :nounzip
    sha256 "c2c278974d6ccdd2ab6e832ad8a17d1595722f4546251b42548289a83c32a875"
  end
  license any_of: ["MIT", "Apache-2.0"]

  def install
    bin.install Dir["another-agentic_0.84.0_linux_*.AppImage"].first => "another-agentic"
    chmod 0755, bin/"another-agentic"
  end
end
