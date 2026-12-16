class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.32.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "9102aa91b3c09f23a3b3c9d3414f164c2e3b365fff0f169f945ebce76c6be5b2"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.32.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "8a81107c1e5bb204ef1e621d019a13b41269ad44c0c21e7d67b84ddd82363b33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.32.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38c5c7cdc4d8ee08146b2cc2a819841c4507dd6c9802b79ca58342cdaa0dbed1"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.32.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2da4df487c73f58c0a9ec059825eebae1cf2e4dabd187a33dd7bf4fccd02ef74"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
