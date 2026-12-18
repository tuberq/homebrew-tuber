class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "16eaaa85e7195035741c16e409de45efc06c00faa13a5c1f3719e8076ae155a5"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "02895cf1cfa40313a38ddc3439339ee0e56323b47d0fdac24c4334dd52b1a3e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "70f71240ef98a6e58b176a8f5de74d277f8e9ee8ce1a142e46b66a785569cc48"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "40a2e1ce186ac8a338045ea9eecb6efcfe75bd0d28ff1c5550b9307a6e384d63"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
