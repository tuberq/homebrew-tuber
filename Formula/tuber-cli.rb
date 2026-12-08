class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.23.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "0b5cdd2f7d60c9906da02c1980ee6e355d9382eff4e9f061b01da7f678878d03"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "5735e4760a7c58c10c014398d3e47a4fc52fe20a68b67d3d3bb019802af99589"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7a0f8313f1c937cc66f956be4fcabbaa340d1efb9aa671607ee960cb02021bfb"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.23.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9dbf3dc310947bb538675fd9cfbe6ae3917429d77cf02893b9b513d7e43fdf46"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
