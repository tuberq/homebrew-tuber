class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "746dc951a77f4d57c63331e9894c71eb52428a3dacbe269e2d80f2661d616408"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "990885427ab749eec7edf760120fc5242f33258c1595bbfb1b43e2ea080fd8ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2827fbbfc1a61a7b72c4ecabf1ebbe73818259742d4662e4474828e017d7e9a9"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1cebfa091dfefbb868ce15b17912ffbf2718c5415a3f7da6d56500d73f40a3fe"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
