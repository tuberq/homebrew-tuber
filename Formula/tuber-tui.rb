class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "2517d1103ba8f338ae2cf4e1ba5488f87bbd727b4ca0b0627edcddd42bdf440e"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "04abaa34d3f5a7b8d96a10e097f317a55d59cf058703ad0272e65f7cf535cd54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "83cd7cd4b8a8a5622012a650be86c1c6e09c222ec230ea4d87d1f14f15a7f294"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "71636bb729c6165807a5072fda2faa923d649cb2099082608ff4b114e4d94b48"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
