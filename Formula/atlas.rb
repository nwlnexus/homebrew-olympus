class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.191.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.191.0/atlas-darwin-aarch64.tar.gz"
      sha256 "bb8173292ef4444f0828fd386e692fd0d8edad329d11840ab7872beab05b7c77"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.191.0/atlas-darwin-x86_64.tar.gz"
      sha256 "7483feadf3f104e97027a6cf4cb0cb4de2f118cc0e3c02d8c021f0bdc4cd9b24"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.191.0/atlas-linux-aarch64.tar.gz"
      sha256 "279fd4d84c98f4b3a9bc05f181d087ab9c00ab4f03bd760c726b72d675dba96e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.191.0/atlas-linux-x86_64.tar.gz"
      sha256 "ddb2672c33b46fdfa88d9f6c3cfd0bd07084f0c30b05664216a2419b14445499"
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
