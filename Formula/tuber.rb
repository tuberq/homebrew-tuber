class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.38.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.38.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "3126687844fc1aa44a31e2ce76c5512a7a1fab247a0463b380c51c4e1c5b7802"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.38.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "6c4e5ee3a0e35db993288561f2f2a228e6cf07e25aa97599040146e4ce82834a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.38.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "729a6efdf7f93c47a9f215ffb879dfca1ab889a3fe878c543ecf6cb14f67f835"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.38.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f2d3df7acf72dc76e5d048c4fc6d3854009e7ab44c586e06db208963e016d421"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
