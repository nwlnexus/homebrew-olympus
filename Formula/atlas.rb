class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.120.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.120.0/atlas-darwin-aarch64.tar.gz"
      sha256 "f3646493962fe2fa3e7957512f8db4ec388ded3194694e9f96e5a6065b67ba42"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.120.0/atlas-darwin-x86_64.tar.gz"
      sha256 "801aa47eb23733c6d402d0081f2e318ff77b0c6f01dbd1bcbd58ef5a9168b9c0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.120.0/atlas-linux-aarch64.tar.gz"
      sha256 "1d3a9b3a877785a2e9a214f40b7e9b79b94d1782ac4fc4aea0ebe374789aa9b9"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.120.0/atlas-linux-x86_64.tar.gz"
      sha256 "3a2fb2c1535199a2dc27e55705c1536179b7f16cbc92d15148bc5190b5bbee1c"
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
