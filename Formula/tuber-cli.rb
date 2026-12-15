class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.28.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "c8b12fad10a8a03d4c3910949e5c8457050e907dc378e3a26e3f721dcdbcf703"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "56c6f6e3a65cc76aa5e138791915a7a39795eaed7ab0b7b5dce8732ca7a63528"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "de6127b314006e113a7b81296fedd16ba0bca9a2045e307a37bdeceaee9d3414"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d380946e3729b4893707a45ba3d29fea9701d1776640547dc6c7c9e1374216a"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
