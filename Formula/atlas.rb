class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.179.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.179.1/atlas-darwin-aarch64.tar.gz"
      sha256 "9268334429383b5852e4572aece8b5290a3dce76497986a0f9b0139c38482a7c"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.179.1/atlas-darwin-x86_64.tar.gz"
      sha256 "397770ba64b5907e4aade3577db20421bea36cd7952282a75cbada72d3398497"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.179.1/atlas-linux-aarch64.tar.gz"
      sha256 "ffec1837fcb9e0352909ed3fbf1506523f271a4af708a5daf1ec1c88bce121b6"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.179.1/atlas-linux-x86_64.tar.gz"
      sha256 "47463a0399d3e6a079a001eb47610512f6f1b6d44498888dfc877a090b614b85"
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
