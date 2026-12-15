class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.30.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "64a7945bf5fb2dd39444ea4408657fabcfd1a0362d0c071035116995b9b32cc3"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.30.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "18ff53b7ca03a34697a9c150f29410824ca40fb141290de755bdf87befd0c164"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.30.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "24da18f8fb07e5fc5f7dff2820d871f333cac88430b3b1303000f18943f86025"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.30.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7a1cfdbca12e46866ff4379125adfa5e51bda499bb670716bf40658a4a4d8ab9"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
