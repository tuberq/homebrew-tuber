class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.24.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "6d0dad03cf45ff0e85262eb683e521b15dc6066549c529e1d6b0e84539a38344"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.24.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "17d2f390d04dfde9b9fa1af8646a4f021ff844397e5199124ea98cf75b6194fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.24.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ec6a90f98b411983df6a8203c47cedacde158da95e1fb225d03908c9b047d1af"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.24.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30ac40bc92bb90fbc166581cd9ecd230a4c4c2b16f668769edf1c7b68052314c"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
