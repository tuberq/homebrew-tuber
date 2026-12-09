class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.24.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "4e03f33afb9b2b74f433b7d32532eb991a724a44d735bc67c8878ccb37cfa954"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "c9f807b6da621ee2286d4d26ffcf4babc5c51592927208b78c37ab60e3492a68"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b2329ef07a10cc68dd8ec34f6f35c3e3520827d4b719ff515daab556824c1932"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.24.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba7c1caf8176ae1e661bf482abb68aeb68cd782333f6217a23d33066751ef044"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
