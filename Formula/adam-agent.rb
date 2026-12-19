class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.40.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.40.0/adam-agent_0.40.0_darwin_arm64.tar.gz"
      sha256 "f1da905b326e3e2b65eeb9052fbc948d1eefd290289a1e5749d55b19ae4f19a2"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.40.0/adam-agent_0.40.0_darwin_amd64.tar.gz"
      sha256 "6b285fa1c032c850d44375345f16e92980ed0dc8fd67c4479c52f9f7738ca3b8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.40.0/adam-agent_0.40.0_linux_arm64.tar.gz"
      sha256 "3751d1c45795776ef179a0765ace62225374a45969690c8d5777469307bf624c"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.40.0/adam-agent_0.40.0_linux_amd64.tar.gz"
      sha256 "849dab04835a3b1e3f6064d5c2cbf8502f341869880158c8d95e6c09d9414e8b"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
