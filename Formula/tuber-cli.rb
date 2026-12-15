class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "a513802ff8d20d199ff275181302b2c2992a604b7e0a8d1bbed27fdd3628e079"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "24a312cb600c6d806e42b2a294584075f4fe31e93d4e9ae6a83792a6370b9140"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "196db31855797c07c29e8b3c90ddf7d17ad608953ee54479a6597947609229e2"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.29.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c50b3aab4958c072eda7ecd6d28d53a5f43f5132bec0f67d640ef679d2149407"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
