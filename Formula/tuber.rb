class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.23.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "b03f2f32959ba389b7f27938eaca209f26b1069dfa0681ab011af0e4ec552fdb"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.23.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "b70a088a65b91b65559170bec708e38f5b5b587603ba0e5016d52714264a62fa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.23.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "51527743054f94ea88d309ef0b64b8d8cd2fbc5c511607ccf70bf2ed5bb35a50"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.23.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e60a154035671d893cdfa96cbb571fdc7b3451747ca23bef91cdb5ad39efa40c"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
