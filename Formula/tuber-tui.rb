class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "4bf38a94ff433143b97f5888725f2e9b1b1d935c8d4c596a6e157cefc9a1c42d"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "cb7f5a6cb7bb112883f7cbf76384047e853f345e4637488114c2edc42167768d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89ce9d9139554e30fb04b3af8419e91cc5fabb4eecb1af5ff21408079fe1bd93"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "49d76c2356992314e2dae204de542a55349d75ff05f552db493e448a36323169"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
