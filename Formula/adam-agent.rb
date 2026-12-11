class AdamAgent < Formula
  desc "Serve an agent folder over A2A: one binary, SQLite on a laptop"
  homepage "https://github.com/vymalo/another-adam-rs"
  version "0.32.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.32.0/adam-agent_0.32.0_darwin_arm64.tar.gz"
      sha256 "6e1c562de4d4a4ecaa4a287ba2e3023d3d9a5d173b58b689c09e5753b13d5524"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.32.0/adam-agent_0.32.0_darwin_amd64.tar.gz"
      sha256 "13643577deb866e58cbe4f1d0aee7f3598243077ec7f1ca69c3a15531525e036"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.32.0/adam-agent_0.32.0_linux_arm64.tar.gz"
      sha256 "a5e37927c4d42063606162099a1eac45dbd2bf7518d166efc6eb379d01a9b363"
    end

    on_intel do
      url "https://github.com/vymalo/another-adam-rs/releases/download/v0.32.0/adam-agent_0.32.0_linux_amd64.tar.gz"
      sha256 "049405469e59ab833ce44a2830c2db9fb15375943e60d842280d90e0f0f64f82"
    end
  end

  def install
    bin.install "adam-agent"
  end

  test do
    system bin/"adam-agent", "--version"
  end
end
