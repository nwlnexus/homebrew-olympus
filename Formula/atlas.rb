class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.182.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.182.0/atlas-darwin-aarch64.tar.gz"
      sha256 "bcfe6bba77227172b8c8b17235ad2d6bfc8a4643aa490776c30b175633e31d9a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.182.0/atlas-darwin-x86_64.tar.gz"
      sha256 "dae99db0093f7c7e841d116607101ec61b38151e5da2f9e22492901c4e1ef9ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.182.0/atlas-linux-aarch64.tar.gz"
      sha256 "c7a06d30f91ab1b6cdf1b2b8e28ea32dceb125e191a549d5ee381957743d5c2e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.182.0/atlas-linux-x86_64.tar.gz"
      sha256 "092998b5453ea5144754f0e4e975a27490712fb2220bc61e7b47dd5865387fb0"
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
