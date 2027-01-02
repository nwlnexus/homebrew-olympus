class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v1.0.0/atlas-darwin-aarch64.tar.gz"
      sha256 "16e0afa923acf1d636f70c44c0fe1bd57314ac66a56f5eba24691479adc4ace3"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v1.0.0/atlas-darwin-x86_64.tar.gz"
      sha256 "dc759e6c42a3d353fa78be42d67cc570c24ce3cc010252452ca2539b1faf0509"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v1.0.0/atlas-linux-aarch64.tar.gz"
      sha256 "4e54668e1e9173e702ddf402e0d81e73753519bfeee4c9005f6a555f7ea64fd5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v1.0.0/atlas-linux-x86_64.tar.gz"
      sha256 "58622e2f83f3a0a090eee200c2b3a048da4160b2de36058be588ba1473dd4967"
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
