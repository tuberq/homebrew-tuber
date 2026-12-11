class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.26.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.26.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "3ffb0583d18304e5de3c09f940d8d376ff16886119e6588a464299bf0e0c8bfc"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.26.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "f213f93f6d814799ef2a335849f65d34237720e27b0963a5a2a9f99cf6a0723c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.26.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28fa83be291afc8439b0129d844ebc8771e231fbe3e6c1e7e85c48c5c3f075c6"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.26.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff0a96212848fbbafb1a07158468c2c030a88fa827b1d75ac02784a328392058"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
