class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.174.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.174.0/atlas-darwin-aarch64.tar.gz"
      sha256 "8da6d5f1f37491ebfb783d15ec0bef0a3c70a243059b61fd189468a7140cee84"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.174.0/atlas-darwin-x86_64.tar.gz"
      sha256 "7de40c2a03d6438d2509a88f27f53ce52c0a3fe44bdb5ffbaa9c497766a0d633"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.174.0/atlas-linux-aarch64.tar.gz"
      sha256 "c8d7a6b7779874e2643665be1003737995d24a2280b8ffcd7f6f5e8bc799996f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.174.0/atlas-linux-x86_64.tar.gz"
      sha256 "89ca04e1018db218282c2f6a259b1fb48cfaf387d4d270a3c7bb8fd3ca872aab"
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
