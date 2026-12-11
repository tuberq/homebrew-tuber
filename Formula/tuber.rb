class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.28.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.28.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "992999f753d4fa7662c8774265e021e59631d2bce7fe8166f8ac95b57236a0a5"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.28.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "bcc5f6469a0c94a09cd48d4a612e98bcd3a1484831c1b3afb8fdaedcdf35c86a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.28.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b675670c64d1770aeee57aa1e3d1163cac7b5d756313a4d21ce698bf137bfc6f"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.28.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "49180262a54ff2363ec42fee5884d62be0f12807a1ec258326d94f48505ef3c9"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
