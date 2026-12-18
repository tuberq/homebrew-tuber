class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "e16ae9503611629912b4b2807bccf36a17d7e2a5b340da88b16a9772ffb4b309"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "4923c904efba52f9a435a6c71c75f419a8b5f736f62d64c1e3f2c10515c5a9c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec907450a852593bdebf515f5af05644228861e7e759fdab16a5ad580db82f53"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "79f6ce889f2950ed94dec2363dc21940b445d3a5b568b2551e2f058ba710c3f3"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
