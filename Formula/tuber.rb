class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.27.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "9497e28b2271f990dbd8e1515e4560e4d67086acae65c3b7b73bd8083354e8df"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.27.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "0fad01fc01f1ce62ca0c94eb39a5082c412cc77c0c60d637bcd0b71964b344a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.27.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49fb4d21225f618c37bc0c2d2dc320dd8ba27168c0a20983ba2574f8789e0e41"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.27.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb933e274abf3872e3dc73d51b257d2ac76f6c70d1a7566da5189ebb6ee0a738"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
