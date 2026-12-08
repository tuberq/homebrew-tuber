class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.22.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "5406c37e91f8d9b7ec7f8f05b5199c0c3dcfb396d4d404ee0c117d5d8f8dcedd"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "c680649991b4fcf57f8484e23ebdf3a4c9adf8079e0f00586dddef74c83ca805"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae410f87ac6090a23c5b3481f19d8c5b4395fe76b7311143ea7d9aeca484ff7c"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.22.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3eb695b43cb4536eb52bd5145d0ee559e4b1b76714e909031af482874e7656f2"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
