class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.160.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.160.0/atlas-darwin-aarch64.tar.gz"
      sha256 "8f8dc94c96229f4dde5c00ebc29050ee0917c4f5ac0e3e74583a792dca430d3b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.160.0/atlas-darwin-x86_64.tar.gz"
      sha256 "9509c258dcab5d128cd4431f8ffb1b392a36685ff10e35321fe70b5ade258bd4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.160.0/atlas-linux-aarch64.tar.gz"
      sha256 "eb9ba66de5774183dab193261a83f53f560fd4567b603a67ebe1789888b6f7aa"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.160.0/atlas-linux-x86_64.tar.gz"
      sha256 "c04b6999136e3896f5000ca3555e881813429f1b74c1761c39e37f329709eb18"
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
