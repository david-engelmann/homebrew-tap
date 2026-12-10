class Arvin < Formula
  desc "Staged kill switch and safety ladder for autonomous agent runs"
  homepage "https://david-engelmann.github.io/arvin/"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/david-engelmann/arvin/releases/download/v0.4.1/arvin-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "6f2d32caae80e6f10f0c57baa50cf233717a644a6d4624d46f8392c25cfcc190"
    end
    on_intel do
      url "https://github.com/david-engelmann/arvin/releases/download/v0.4.1/arvin-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "be812135b3e4d904c37866e7b2eafdd4b88b8c39208f3092cd0467ea86b2244e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/david-engelmann/arvin/releases/download/v0.4.1/arvin-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bae0a7d19f5b05c8421d831d023c73ec3ad0ecd19e62668689b862a929c0e159"
    end
    on_intel do
      url "https://github.com/david-engelmann/arvin/releases/download/v0.4.1/arvin-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3cdc2c585c42b9b1eede5399bba2795ca13d78c6937ee59eb433c08c4f85258"
    end
  end

  def install
    bin.install "arvin"
  end

  test do
    assert_match "arvin #{version}", shell_output("#{bin}/arvin --version")
  end
end
