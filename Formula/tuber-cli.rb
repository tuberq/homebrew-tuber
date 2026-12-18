class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.32.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "379a0348aa23666a108b0b28c9949486b66e13cdfb9cae2a84e8903f0c746511"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "1cb0e1efcb8039c0cba37bf7ee4e14c04a6ecfc0556b44588d5d9f08d08fea05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9b2d43fdd62e0d4673ac43e768cbfb55bab8d202e25ecc0e897ab0529d0a1933"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.32.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e9c77b9f29a8c6a3d436476ca0e00ae41bb73ddaecb9cd19d6189360dea1b250"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
