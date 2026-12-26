class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.46.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.46.0/adam-agent_0.46.0_darwin_arm64.tar.gz"
      sha256 "f55005e77ad73b82ea5e72aacf743fdcd12e15d5555c9be414aae458b9c8a38c"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.46.0/adam-agent_0.46.0_darwin_amd64.tar.gz"
      sha256 "124449745891d6dcb7e0c666c8a8e1e601e39d73db0544525d4bdf67353b4f31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.46.0/adam-agent_0.46.0_linux_arm64.tar.gz"
      sha256 "0638ff3a292aa8f94aeca9c296cdbe129b3a692ae6642aa9cf5ac002bf8cf653"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.46.0/adam-agent_0.46.0_linux_amd64.tar.gz"
      sha256 "197b19e933a887efaf75b4da983ed2cd1be90ca944852bb27c9dca6e6444e6db"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
