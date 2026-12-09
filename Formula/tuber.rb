class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.22.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "94716c29e02cd98d0c978f9f9c7bbba37d474ee1811d6ec067383c99b2de000c"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.22.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "660f017b6325ca07bcca533e5854ef030ea7a956ca797c509f40a475a29b91b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.22.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa40481b324c1d5063f0e587a0c5e2e88b63da458c06233aeb02796b8273f253"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.22.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7dc6fabf3e7a49ede0816976d52d0c537dc3a7a5b3485bca721f25fbcba82b96"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
