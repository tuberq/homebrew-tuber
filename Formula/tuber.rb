class Tuber < Formula
  desc "A fast work queue - Rust rewrite of beanstalkd"
  homepage "https://github.com/tuberq/tuber"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.21.0/tuber-aarch64-apple-darwin.tar.gz"
      sha256 "400efe62b2f1f3ec921ad8a4989e42141c4cb12a660ec06688664169d3763eb5"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.21.0/tuber-x86_64-apple-darwin.tar.gz"
      sha256 "9e503145bdb13e45514e7c8ac73b8b6ff45407d435ca91889eb8631fd3b196ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/tuberq/tuber/releases/download/v0.21.0/tuber-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a933678f9dc6ee3c11de7c012123289e4960ea5a5016c42ef7c3143187f64f6"
    end
    on_intel do
      url "https://github.com/tuberq/tuber/releases/download/v0.21.0/tuber-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ea9613865b160a62f7f9513d4c0e822b912f558a2ad0c18822b053451d043422"
    end
  end

  def install
    bin.install "tuber"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tuber --version")
  end
end
