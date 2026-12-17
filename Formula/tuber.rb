class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.34.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "3b315170ae51676ca6c02c0e3698d46b1d016ebd9404cad1b57e69271c7cc9be"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "a02f4a0b22d457b85cccc3a13deed2f808392ce79988c53ea128922f811c36c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e1be16bf30ac5b0f1da94b55407fbcb65e19927e1b21d22a6edc8e81d304509a"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.34.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "766826a4b63caed207843ce52d558dcf61c238b56b84b6cc8f85fc8dd253313b"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
