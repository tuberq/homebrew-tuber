class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "180727de643a3b6efa07810e14efeb3aa439d4593e768f79f0dbe15a220a3839"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "b5eb56907c72600c351cdb93f8ec87acaa89e130bc77660ea905a626acdb5114"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b957c6681d7ed190f1b182079ba6c33fe5540e83818e5dadb1f4ebfb2927bc9a"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.26.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ff0701dd84ca0a288f813aa209d9cd98e73a605265ec185d69d1f5087e09d6c2"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
