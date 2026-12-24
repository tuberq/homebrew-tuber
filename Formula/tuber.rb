class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.39.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.39.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "e19376576d4b4f32abe886e3d872acb624bb35a5aa496a7586b31130916472ff"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.39.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "905152e1033d9912e93546c9fa6563bf1ebc95abdd5978e09a66724a79173061"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.39.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "650d008888f66d02d7cb60909fddf7e2c1c20b667ec667b3b44b25a87bb17046"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.39.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3f8fb7dca10467130d3ae35b599985ef2d788e6e09499dfd7e9de4738902cdc"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
