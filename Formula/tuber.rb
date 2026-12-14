class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.29.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.29.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "d0332a3f9bab0c08c013c44a1352b4dd4f10f5daeaa0e097716be81f2dc45abe"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.29.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "46c1ab2ba6ebae4d0006e6986b1025ad2aa12575b36de28e0ab82a478018d37d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.29.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "756f0d6197a67166915ef35208c344e7bd4c17b5e0f3b3e7272743efb3864c91"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.29.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b359c8142e4cd3143ed5b6bcf6f4f03712e375189f4cd7f0380a1725b4580f78"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
