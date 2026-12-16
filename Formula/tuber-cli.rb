class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.31.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "2809e7c024120a4ce0c71b6561dd7f6820da045685ef22094f050ede7841e3ed"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "a631529280ef27a133005395575b0ec15d0db094210822a17e8c2b1a2dd00138"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24927d6b8548f714049b57de5937b3cf4a11e936df99e2553a1485e68797b741"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "170443576c7b173d4e858242e38d937d6f081c69733f01e698cc066f9efe3af9"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
