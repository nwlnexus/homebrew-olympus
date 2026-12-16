class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.152.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.0/atlas-darwin-aarch64.tar.gz"
      sha256 "ad2ad1b4cc5ae7012e13e7bdb4878c76dfa31ec8336d893ac8065209f40426d2"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.0/atlas-darwin-x86_64.tar.gz"
      sha256 "e2fc67475a7a22677406dffdc7d71c0fc67cc2dd7097ff983e9b79308604766e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.0/atlas-linux-aarch64.tar.gz"
      sha256 "d459da832bd73d64d037a0004f7b4b086825d5e209899434598f9f9408723b21"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.0/atlas-linux-x86_64.tar.gz"
      sha256 "dc138c9f28a9201485d83d1db005f21e322f5d1a38a4f68f9f972ef1b78c8d2f"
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
