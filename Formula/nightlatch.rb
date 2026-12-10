class Nightlatch < Formula
  desc "Encrypted capability secrets broker for autonomous agents"
  homepage "https://david-engelmann.github.io/nightlatch/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.5.0/nightlatch-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "c191cc3b96e31dbcf6e9aaaa9b58fcfd60aa0fb7a6b8c30c74ab38d35ccb030f"
    end
    on_intel do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.5.0/nightlatch-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "33a8b0d46dccfb6d372477b286acbb338027a2e492ff4bfacd73b6d7aa97bf1c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.5.0/nightlatch-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06b9b875c2035d64cd33380c60ec35bcdcf544063b045ac84432fd98bb47195d"
    end
    on_intel do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.5.0/nightlatch-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ba0c6b39f765e65fde5f214591fb73e298493513c6c3338683e3640868da65be"
    end
  end

  def install
    bin.install "nightlatch"
  end

  test do
    assert_match "nightlatch #{version}", shell_output("#{bin}/nightlatch --version")
  end
end
