class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.153.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.0/atlas-darwin-aarch64.tar.gz"
      sha256 "96145bcd2b58e3b5470bb7cbf9faed97321219e850c59ae18de0e71cbb6fda9f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.0/atlas-darwin-x86_64.tar.gz"
      sha256 "8c22239bb5db85d8841b892d3d89cde6d38acc6f7ee63cab22fc79ed4e2068b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.0/atlas-linux-aarch64.tar.gz"
      sha256 "4f3fe641a77f40e2a7c04c8d159506b4bcfad6ff65c74b3624df412dc7dd4b5a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.0/atlas-linux-x86_64.tar.gz"
      sha256 "12a3db4fe7e97e55e3ac0d0ebcab3c1b885f9ec2ac7108474a1af1e67e4ccbaf"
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
