class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.37.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.37.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "c16a0766184a474a0070b24ca3cfeebd80b9468424e95747a549936b86424e40"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.37.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "589b576447d3e4d721dfdf645ee173093b75bde6881cf518d90d631ed0835ce9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.37.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dbe0f79195d43acc7f8ac6ae53f0572320bbf9177b15c64f739026c77cd13567"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.37.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f64aa8a67258e31f9b2a533ae2542ff18ef764b3542706fa78baca8688c0c8e6"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
