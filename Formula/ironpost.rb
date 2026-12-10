class Ironpost < Formula
  desc "Local tool-call firewall for shell, file, and network calls"
  homepage "https://david-engelmann.github.io/ironpost/"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/david-engelmann/ironpost/releases/download/v0.4.1/ironpost-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "12b991682cc0ed0f5290158c03015a78115cd86aaa3d2b25da2e0d2997410992"
    end
    on_intel do
      url "https://github.com/david-engelmann/ironpost/releases/download/v0.4.1/ironpost-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "22edd81b5daaf3854877990634295a1847f91855492ef06454f7bca054a2af8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/david-engelmann/ironpost/releases/download/v0.4.1/ironpost-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "266ed925613494c82fa92facca3bc10780b9f9ebf2d1935113d63a996df88d4d"
    end
    on_intel do
      url "https://github.com/david-engelmann/ironpost/releases/download/v0.4.1/ironpost-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa0eff0cd210533f3a283eb901e3214fb8d8e7657900d9c9c9d11f8df78eb804"
    end
  end

  def install
    bin.install "ironpost"
  end

  test do
    assert_match "ironpost #{version}", shell_output("#{bin}/ironpost --version")
  end
end
