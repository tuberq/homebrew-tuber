class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "884b60cdc35fa382ad9b049f6488a0b2639e785194158951f96f1bb4d98d0893"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "ca716e928159108c7f9091a602c98c4b48c5623538205b3cebaf1fe9ac77a53e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3951c3131f90250b1913e72065aecec8a08732c8a3bf7755b2860d2f9194870"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d5959d49e289f275bca515ec13c7baa74d71d13e5caaf619448f62b6d40ed364"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
