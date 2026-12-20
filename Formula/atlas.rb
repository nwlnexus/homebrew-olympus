class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.164.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.164.0/atlas-darwin-aarch64.tar.gz"
      sha256 "d64f64c62e97327b28179742475917d91acc7e59fbd92d000d7ecc7e3169aeb6"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.164.0/atlas-darwin-x86_64.tar.gz"
      sha256 "6e55a6982b9f8e9ae8648ef686e49393a9e69663a1651a086507ac49679bc0ff"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.164.0/atlas-linux-aarch64.tar.gz"
      sha256 "a7301aefe520c46a0678139b2fc98d0c715c5d17c1e33e8772f1f57f2552b580"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.164.0/atlas-linux-x86_64.tar.gz"
      sha256 "67d1c2454ee16681014bbb0ee35307e79cdc151a3bd18456aecc659515a3f739"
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
