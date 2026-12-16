class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.31.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "473ad0100290e5ddb7666461566e0366a8d59b69bf3bea83ed43e49260ccb558"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "cb3fb6e5a8ae64881af8746d53751fb9feacfdd18ce7b752becc1bb68f91ad20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "78d722d3fdd07d73ffb2fe1ec5ff79a1c9c2952470419b01ad152c769a48941d"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.31.1/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f9af10b8f4e700823bf01a2069c28c4a5a32d3b853f5d647798975d09c9dfb45"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
