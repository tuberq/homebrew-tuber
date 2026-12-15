class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "fad584b1cc440715f297e13e07f414dffe3c4693d79b543205e47a1a2f242d16"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "de0f2db2e3ed9a21d29de54062e27606b849173a72005653f68b473c5c75b76b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e6b9d6be04a67b42c650d40cc91ce759b16e84172963ede7fc7aaae4814e40cf"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a228757748a2d769369911575f2503ec6a4a325146a9c6c558953389ebe5be6c"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
