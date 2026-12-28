class Ostensible < Formula
  desc "Mutate code under test and scan mock tautologies to convict tests that cannot fail"
  homepage "https://david-engelmann.github.io/ostensible/"
  version "0.30.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/david-engelmann/ostensible/releases/download/v0.30.0/ostensible-v0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "03b4d1e84e238b417ac34ecc461ddd54240ab5a1220dd23c962a6cc92cb076f6"
    end

    on_intel do
      url "https://github.com/david-engelmann/ostensible/releases/download/v0.30.0/ostensible-v0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "470a622e545237180aee908c1d75518292a5636b93a833c1d3e28c66727dc9e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/david-engelmann/ostensible/releases/download/v0.30.0/ostensible-v0.30.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5529365b53a72c5f630c964fb1dc7de8b14b5fc6f03599246b78641d6338d0ff"
    end

    on_intel do
      url "https://github.com/david-engelmann/ostensible/releases/download/v0.30.0/ostensible-v0.30.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1fc4d6ebcb2f598a1748bfe777fe6b48476ab08258c6032d84c537094bd27f06"
    end
  end

  def install
    bin.install "ostensible"
  end

  test do
    assert_match "ostensible #{version}", shell_output("#{bin}/ostensible --version")
  end
end
