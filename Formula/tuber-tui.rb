class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "8e4057134cb04ca3de9f22ccc5ccafcfc5683319d388c5420b3d0874bac840b3"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "3ba460779f333eca99cafdf82866a08f7869874ecba423ed41065a05275c3b6b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ecf9ccb46af164fe5a5c6456073d58a31d722fcb002bc1e546de4a18dccbc351"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6f556b8b6767c1493490cd8622b6a4b21d5a26c22f08f77454fb22bb1efb2a44"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
