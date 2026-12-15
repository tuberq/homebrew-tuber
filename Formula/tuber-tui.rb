class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.28.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "d6d01f6ae287a3ba4a849202fef252a603ed52501b8fba66db2c0fc6df371df3"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "9832a2bc839a85313b99c8e6170164a720e3f789c35cd6c9f549f68290dfec78"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7363c00f23a953fe4fc229cfc94c87b105cfeb24f7c2c7def4e7b6508a1dffcb"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.28.1/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c8f63f89a49fd639347539c644912e6caad4269457f8d890fbc9cee7d0d924be"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
