class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.19.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "a98a8e89a47a4b65c461ff20d5eea42c4eeaa265a6d5296658a75f04494807a7"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.19.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "c3ae8c989986a249db2a7ef8be437f1f5ba8c50fe5213edadeb1b37dfde52ed9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.19.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b168763b45e3a18c125e16e99b48cf1d2f0ab80c42ca31c6291e31f4ce016d4"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.19.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0cb5e1ad53846f3c6ae6be5c739b1871473d2db61eb82b25997e03e0c9514d15"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
