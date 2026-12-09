class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.20.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.20.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "b129baecbc9579e020590d41ab8b2900a3ba519e21034ecc07ec7dc0248a9aa2"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.20.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "bf7642793bd1cc54ef3f385594368a8f090af5681710bb8119178faba916e1aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.20.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf17abae278e8cefbba21b2c9ffa8592af56a16f8a2585b271d80c62a6ee61e8"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.20.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "449ddf0301047fa06a489dbc85fcb27e536448b6c4df148ff2ed2f7337be9a35"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
