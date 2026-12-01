class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.128.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.128.0/atlas-darwin-aarch64.tar.gz"
      sha256 "ca454b0d199feaded9b5e2b38cc77b7de78282bc2d2fdecb0d6438fc110a6a0c"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.128.0/atlas-darwin-x86_64.tar.gz"
      sha256 "5a24191167d3e54a5d35f9495e10eb05e44a63d9017e9485303ef7a01a9cd72a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.128.0/atlas-linux-aarch64.tar.gz"
      sha256 "3c439fc35aca53c59a51fde102bcfff4cc357fde55d23bbf14aa23f0cc6c3adc"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.128.0/atlas-linux-x86_64.tar.gz"
      sha256 "550aaa8d87bf9c35a5f4efcaed05c511cd41877b7d403a3a0412f1108bedd234"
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
