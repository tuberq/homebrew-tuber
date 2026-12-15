class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.31.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.31.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "9be3acbd11bf4725ab8df8109aa3f1a2b285640f8d5c52a3aefab5159ffe83be"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.31.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "ede0fc592f30fdac6f8887673d1d2ebaec30c1a7ef65d563487a36d571837ffd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.31.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d27a7d130e43e1ad8d3e3e4ebe1b604aa1e6a720e1a5afa7e4942c10761108d"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.31.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ecac6a7fd3d99db1283b6b6beeaf2b896342c376d2c9afbef996798380e14910"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
