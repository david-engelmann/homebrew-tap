class Nightlatch < Formula
  desc "Encrypted capability secrets broker for autonomous agents"
  homepage "https://david-engelmann.github.io/nightlatch/"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.4.1/nightlatch-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "0f2939ab2f00d0aa3ca1d1dd85648438e60145a8f5bd2f4b485183d0dac4da91"
    end
    on_intel do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.4.1/nightlatch-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "3b1ac20ae1b0fce840d177afb23552a96ee18023fc32100ead3b750e790ddfe1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.4.1/nightlatch-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e215b17de12a21ac5b1204d7df6f3a2e5c6fea87d21b8a3c9eb632df20f32cb9"
    end
    on_intel do
      url "https://github.com/david-engelmann/nightlatch/releases/download/v0.4.1/nightlatch-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b2103cad427add102a71fb7665fbe310475a98e477ae9034420b219f8f8b5343"
    end
  end

  def install
    bin.install "nightlatch"
  end

  test do
    assert_match "nightlatch #{version}", shell_output("#{bin}/nightlatch --version")
  end
end
