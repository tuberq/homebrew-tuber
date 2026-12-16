class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.33.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "91cd0a128a650733438e11997147c7deeb1c1e0581646d151f9ba16763e46422"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.33.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "e8f4995005a5b0011ad185f7a76bf2003f219ec92d05464cdc20986316a3470a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.33.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8ed74a683aec8082a04a2b3f92b6b68742803bbd3f47095622b7401d49403f7f"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.33.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "098136680fe5c6da04887719800d6ff980ffbfc0511d90ac3e522352148c7dfd"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
