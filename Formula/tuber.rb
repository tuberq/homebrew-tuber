class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.35.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.35.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "302586db919c73293f8815df98c3058a5c09b2d689fe6ad7484e9922d39bfab7"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.35.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "fec9ff3178727da0aa812c8ea5fe4b497089c302135dfdb4300475c031a0ba3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.35.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d04b3fe40af3324b8bc923cef6184dd8a6598823b641386f49328621d692ad0"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.35.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7626f51c7ebbb37da678b67b625436d695cc3bc45948ee12109b799d7feab284"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
