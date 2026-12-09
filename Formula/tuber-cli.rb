class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "97a82ddf7ec863f242e905e36406cdd7104ccc120b46b2b78b9bd4bf2180ead8"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "6c1d825dc489e4f4a7de5c3724dbbc9bdafdd40cfe658453665a4a48f43abc8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7809f7e1c0335a913515df18c960bf20f02efa3d83d153ec2e171bf9572a6072"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55bc8d6d95a0fc5d4ae7765479b43b21bf70748c375787209b9bbfa83f2745f3"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
