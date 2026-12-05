class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.16.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.16.0/adam-agent_0.16.0_darwin_arm64.tar.gz"
      sha256 "eef3e5796f202c7ca7b9540a213779ce86eda2977af2e0d0edaef630db9b77fc"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.16.0/adam-agent_0.16.0_darwin_amd64.tar.gz"
      sha256 "bf0a3bbe0d17ea2ba1fbb2777edf5b5bb7ed005d66f9c773e2a6600d4c40f735"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.16.0/adam-agent_0.16.0_linux_arm64.tar.gz"
      sha256 "90897cdf68f12d5e48df99433037313b2e95e36fd702033b2cda5ec03e03b0f2"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.16.0/adam-agent_0.16.0_linux_amd64.tar.gz"
      sha256 "a1e735ac58770590c39a2ca7391b7278314435d0e7e0160ed163311e1a4b24d9"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
