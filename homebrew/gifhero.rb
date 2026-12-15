class Gifhero < Formula
  desc "High-compression GIF encoder — smaller files than gifski with better VMAF"
  homepage "https://github.com/Gabe-LS/gifhero"
  version "1.0.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Gabe-LS/gifhero/releases/download/v#{version}/gifhero-aarch64-apple-darwin.tar.gz"
      sha256 "1366752f430401383564b19a3370991fbb6a69ca3ca698969b91c7f2a9c1cb3a"
    else
      url "https://github.com/Gabe-LS/gifhero/releases/download/v#{version}/gifhero-x86_64-apple-darwin.tar.gz"
      sha256 "bdb2d49b8e9a26fcde6c3cacbafb0f2385dcf3e4b5528368bd4e01fc267aa6c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Gabe-LS/gifhero/releases/download/v#{version}/gifhero-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f49d36a98e46d30508a5213954d2bcb9eb395e6e24cc78be0e80b69a0e742a20"
    else
      url "https://github.com/Gabe-LS/gifhero/releases/download/v#{version}/gifhero-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dbfd33e3f3c557931d4bdf98f8514d9aeb1e787767b087574cf1b21c0e3bbbf5"
    end
  end

  depends_on "ffmpeg"

  def install
    bin.install "gifhero"
  end

  test do
    assert_match "gifhero", shell_output("#{bin}/gifhero --help")
  end
end
