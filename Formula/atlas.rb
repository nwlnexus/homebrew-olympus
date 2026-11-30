class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.125.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.0/atlas-darwin-aarch64.tar.gz"
      sha256 "5cb7b419fdf1deda059ce8e13b56b68708caa2e0184d5f8f3e6f3bdad52d5686"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.0/atlas-darwin-x86_64.tar.gz"
      sha256 "9ddda656972ffeebcc9418919198affcace17897f596ac34180abe953214aecb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.0/atlas-linux-aarch64.tar.gz"
      sha256 "14b365ddde3e33ecc5dacc34e783bd46d200d9e5dc41351ab2c7d82e74e8c2fa"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.0/atlas-linux-x86_64.tar.gz"
      sha256 "8c0f10c70a4ca96b407066d1a051246b8297a43cd26911c8a3cc2609c9450003"
    end
  end

  def install
    bin.install "atlas"
    (etc/"atlas").mkpath
    File.write("#{etc}/atlas/install-method", "brew")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/atlas --version")
  end
end
