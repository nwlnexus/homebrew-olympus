class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.130.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.130.0/atlas-darwin-aarch64.tar.gz"
      sha256 "11a74416478fb84544296d1f7803ed0e95fb78d3ac5e124952f918b73216149f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.130.0/atlas-darwin-x86_64.tar.gz"
      sha256 "6703622fb4e2d5b42fe580989fc570dc301cf76bd7e2bf2f3c30a513e10b092d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.130.0/atlas-linux-aarch64.tar.gz"
      sha256 "edfee0f69e8f39ab0598a29aaeb3fb2484dc3d19ce74149d255dda5d5ddf7f12"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.130.0/atlas-linux-x86_64.tar.gz"
      sha256 "3c887590c5b448a0890c37bb0048d0d57d286c505026ff936c12b0f979905c4b"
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
