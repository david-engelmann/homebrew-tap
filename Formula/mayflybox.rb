class Mayflybox < Formula
  desc "Disposable Linux namespace sandbox for single-command agent tasks"
  homepage "https://david-engelmann.github.io/mayflybox/"
  license "MIT"

  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/david-engelmann/mayflybox/releases/download/v0.4.1/mayflybox-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "314fb4092b34ed20ca91cd454b14fa8f8c1c4a3e9e547842c57d0ec867c5ac81"
    end

    on_intel do
      url "https://github.com/david-engelmann/mayflybox/releases/download/v0.4.1/mayflybox-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27a7bba1dd67873900d7594f7c601240792af5d23e51dcddbf77e0379cae5580"
    end
  end

  def install
    bin.install "mayflybox"
    generate_completions_from_executable(bin/"mayflybox", "completions")
  end

  test do
    assert_match "mayflybox #{version}", shell_output("#{bin}/mayflybox --version")
    assert_match "\"default_backend\"", shell_output("#{bin}/mayflybox doctor --format json")
  end
end
