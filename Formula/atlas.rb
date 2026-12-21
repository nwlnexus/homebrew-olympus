class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.169.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.169.0/atlas-darwin-aarch64.tar.gz"
      sha256 "71e7d5b83509df930ecc879d840cd545e5d83c000f0ba8ae90b0c5233e2023b1"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.169.0/atlas-darwin-x86_64.tar.gz"
      sha256 "4fbb47850fb2d0389365290009444c62292497078a11e6fb9c8ea6536d674bf2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.169.0/atlas-linux-aarch64.tar.gz"
      sha256 "1e1a48a24c55c24d225dcc3aa516b0fd2760707c9a42f5af4192a430027f23fd"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.169.0/atlas-linux-x86_64.tar.gz"
      sha256 "3efde1afb14fe1966d16a9e9aad58f895010d539003c0fa0f9fcb22741c47015"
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
