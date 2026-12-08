class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.18.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.18.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "17d4aefc68546237cb1ac0d86c6a8cfae4fe70092cb529811c3b03b428872229"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.18.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "9817fe5332272401c90cad651d0c87983caf82117b4f2c213c2ee4a46e4b1ec2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.18.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e78c52337bdb96dd93a36148fccc4fede400a92913b2455715a7a527cff8cd8"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.18.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb0378a1cebfa7bd32885bdb3375eda4f78054a0ff6161f63b9edbd3ca9ef6c9"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
