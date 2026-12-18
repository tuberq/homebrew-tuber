class TuberCli < Formula
  desc "CLI client for tuber work queue"
  homepage "https://github.com/tuberq/tuber-rs"
  version "0.33.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-cli-aarch64-apple-darwin.tar.gz"
      sha256 "24e4df9b47d0503576c21e00217a39144a4a3f487880f5b680e2356faee48188"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-cli-x86_64-apple-darwin.tar.gz"
      sha256 "e90c88e4db02fe74545c5efc02d969ec0a4aa3c01033cd3bac718714b0b4e3a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-cli-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c6855e67c63adb8c783607e1aeab95b9127fe82726674fb509f660748926d344"
    end
    on_intel do
      url "https://github.com/tuberq/tuber-rs/releases/download/v0.33.0/tuber-cli-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e8a5c4af99e8f07f3a7f0cf1268cd158e73e39f358da1a16e06b425dae760daf"
    end
  end

  def install
    bin.install "tuber-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber-cli --version")
  end
end
