class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.25.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "dacc57739aa8e09d0f34ae712c130f58ace65a034ff3be4f525da51ec1463a91"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "1a6ef1d5519e58bcdc2b0d4ec2b999400fbb14dbd1f2fc1cbe32e82aee3c1eb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f249103745dce0ccb16b998c84f64ffae91e1c6af4c2d6971f66fc550e9d91e1"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.25.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d2f513af1c94bee43dd436ab5fb77bb064a3d80acbe7db4a3c78af779e0ef881"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
