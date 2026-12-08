class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "85ba82147597dc651f2a8dce1388d9c59010a5cd7c45fc78ee5e6eb272646dbe"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "8d052cfc31ecd92a0f966ec8b184bca9025f018cd36b8259c4309409046588be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e2fe93f9e669c0817ce63d30cc2a04ab6cf540342fdec767907677bb9730b936"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f79c6619a5a64140b384c8d6a3af01538623e97f8390976f5857d3b6ed680b6b"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
