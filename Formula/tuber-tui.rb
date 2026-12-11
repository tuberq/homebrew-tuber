class TuberTui < Formula
  desc "Terminal UI for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.27.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-tui-aarch64-apple-darwin.tar.gz"
      sha256 "b283f534ef93ca68cb7931400ec2ded9398a2dd9d45dc319918916bcd7e62947"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-tui-x86_64-apple-darwin.tar.gz"
      sha256 "04d534f360d7cf0f5030687a61a0e85f098efcf9b533a537e4e23f3fc2ac5c4e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-tui-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f97ed1102e66c6a62b31f13eb53d4ba1a4c88f007da20584d2df2454320ccba5"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.27.0/tuber-tui-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a5c839a631179bf1a5d7d74ef1fc1d781b6d606c87783ce9a08dad33b649b787"
    end
  end

  def install
    bin.install "tuber-tui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-tui --version")
  end
end
