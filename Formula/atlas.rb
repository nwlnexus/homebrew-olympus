class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.123.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.123.0/atlas-darwin-aarch64.tar.gz"
      sha256 "bf6cd846c9fa5a22918b2d767f082fcfd5fbd089e71b83d3dfa1fa63e8c9a7a8"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.123.0/atlas-darwin-x86_64.tar.gz"
      sha256 "696ae3098dd4ad7d0a12fe4591c1a20ca0557eed686771dabd1d422eadd5c942"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.123.0/atlas-linux-aarch64.tar.gz"
      sha256 "2069a90c2b9f722392119a096ceaa20cd5741017fc05b1e0886f0661e01a896f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.123.0/atlas-linux-x86_64.tar.gz"
      sha256 "4dabaa64957aad31103f2a25c2e71d9606807ed9b2f8f1f77e6bc4e65521d37f"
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
