class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.33.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.33.0/adam-agent_0.33.0_darwin_arm64.tar.gz"
      sha256 "0b16adbd3a408f4c73d9d1bb230a309fa9b731673b25f08159612f59562ce007"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.33.0/adam-agent_0.33.0_darwin_amd64.tar.gz"
      sha256 "a23683096e82a3ad769833e6bcdf6cc7a65f958787e126b719c474be3f089105"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.33.0/adam-agent_0.33.0_linux_arm64.tar.gz"
      sha256 "7b96552483fce8d23dd80719ea455fff6a101ab0b731de26ef00bb5872269498"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.33.0/adam-agent_0.33.0_linux_amd64.tar.gz"
      sha256 "e6bb3b6d32a2a38255d653bb33b982649fba403fa21412bf1d05795211320dbc"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
