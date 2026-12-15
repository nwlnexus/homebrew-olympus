class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.146.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.146.0/atlas-darwin-aarch64.tar.gz"
      sha256 "f665777d2812938ff9d55a1c3a7bb11c76ae5d83f4eabba47ee048474fd58fc5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.146.0/atlas-darwin-x86_64.tar.gz"
      sha256 "7362f73e642042f46d20f266dcfa49a7f0966e18493185660f806a322a76843a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.146.0/atlas-linux-aarch64.tar.gz"
      sha256 "6c6121b5104122e9307c598af1666f174d135b40e367dd35c9109ce22925e34f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.146.0/atlas-linux-x86_64.tar.gz"
      sha256 "42ccdab6de9e3551d772a1b002b1a34249abd302321100a2140b75f56b22eeaa"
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
