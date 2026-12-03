class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.11.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.11.0/adam-agent_0.11.0_darwin_arm64.tar.gz"
      sha256 "5b9ade83d46854eef2b30229e794b44784bad676c21acef39a8f410991bccf67"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.11.0/adam-agent_0.11.0_darwin_amd64.tar.gz"
      sha256 "72cd077b51f5abfc1e78b8705d1149c5cad62cb4d1de8aac5e856f3e2ca5f211"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.11.0/adam-agent_0.11.0_linux_arm64.tar.gz"
      sha256 "2c92ab548a8c4ee7e7a10d9e76909fa7593b9b6059ef23c254a2f0fe30f1be9a"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.11.0/adam-agent_0.11.0_linux_amd64.tar.gz"
      sha256 "8be19a11deb4867b70a3b2fd56be61ee7f970bdfe7a29570bec430fe76150af8"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
