class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.34.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.1/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "85df9f5ab53fd8ac7d30d37f6e4662fbc8ab359452b1b91c5d9274169df0aab9"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.1/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "cc7b17bb3f95218a53e12a340b979c865a06247b414e1892841f1003a78b0e1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.1/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7481640565fa31d06261516d5f5082492455ce82ec55376388bb391163ad5500"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.1/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7849822eff805dbca04c9465192def3f7771f188be10a066354a71ea49a8d33"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
