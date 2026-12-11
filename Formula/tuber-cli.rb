class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "4990ced6554765c5211183d959e2c3fa08ebab0d29bbd4f38ed0e9514a977ea4"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "0c654520dfd7ca3913a26529085be6c27781cce62225dbf57629b807c6dcd9b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab501933810c9dd18283baf51163e061f67163c0fab8960d80d06e39ee105aa5"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3df8c308210de25fbbb7ea65e20ed911e8e1a7bda0214e363bc60c2d1d530ba7"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
