class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "d612531ae1b63249910b0da1ec63c111f662cb5a68372e2f03da3b4f51012907"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "5e728ce22b1927eed28cc18db0c2773c08a515fc2b89840f91ecf6b13b38d334"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "00360c2495a518885c3cba27b0ad9e937773f12a5164330374324e3be2ae3186"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "831e0235a78596c7e016d47586ec777a27a68a65a1b7aa353cdcf1eecbaea3af"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
