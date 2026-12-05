class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.17.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.17.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "5fc8b81567c6dee6d69e338aa80d17d72c50dbb8a62160e205a26403dd9d45ee"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.17.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "9a9de792ae51654180131bd79c41f136cefb00a7bfd602975ffd0eb594692fbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.17.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ccefd774ade9fe7fbcc167e318cf1faa9843c8ebdebc52dd3d502ded29a4fea"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.17.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "06165d08f6433c396ee70759b679d43faf67a0e92a20f2fa8979016ed10374c3"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
