class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.156.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.156.0/atlas-darwin-aarch64.tar.gz"
      sha256 "f6313cd002df4810e84bd6a31202ba217844d07064f15c082d92b80fc5426769"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.156.0/atlas-darwin-x86_64.tar.gz"
      sha256 "4ad132804355a2f1980b856a66a81431fc92a6b1a92f5d9d18e1adceccba0c6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.156.0/atlas-linux-aarch64.tar.gz"
      sha256 "fc59c2a794a3b11b78d9151b86d6b2fdea56731667746d6ebf1e6a4023e8e543"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.156.0/atlas-linux-x86_64.tar.gz"
      sha256 "9aad1a3d10ab5ca7ea2a0ecd4f5c9f75be5b2d4680df5d23e35549bd2cfd9540"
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
