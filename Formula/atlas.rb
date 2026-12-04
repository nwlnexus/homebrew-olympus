class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.131.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.0/atlas-darwin-aarch64.tar.gz"
      sha256 "8f71d3a5d5e32cba374b07485e212ee452ef526275d510c7eb383b496c1a2ec5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.0/atlas-darwin-x86_64.tar.gz"
      sha256 "7142d3431a4f41c64a8df8514758f9e4566a4751aef895cf7ddbd5ffbc37e3b2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.0/atlas-linux-aarch64.tar.gz"
      sha256 "c59a66e0f31b7b00ddb25dd96e6a1c42261b35555646dffeee91b985dbfb86bf"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.0/atlas-linux-x86_64.tar.gz"
      sha256 "fb243fcc28fc68eea3384d75abfa874a2040b87b93987cae1718a72d284be6e4"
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
