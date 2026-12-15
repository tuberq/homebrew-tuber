class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "d0371d29d2e699f56cfca401fa9137ce0aea2322eecbfe9e8cfcf964b62e8324"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "866feebd9850b7b5134dac2baa83ff90fbb3f8b78c1d6d5aaabd3e2cea3845a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6745bd98a76ff589f2f8bb741935f70656df44108f8568f85855f631d95ea40"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.30.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5d5bd426e200dcddcffddf9fc82730adf4c43c79c54c8b380182fec5c7e301d7"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
