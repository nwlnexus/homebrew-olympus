class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.155.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.155.0/atlas-darwin-aarch64.tar.gz"
      sha256 "a7202d246794a3da228cb1f645cd89d9c8fcf3cb959e7be9dd5ca9797da63aa5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.155.0/atlas-darwin-x86_64.tar.gz"
      sha256 "4f0ec2be88b6190c73dfcc4852395393407e2205d35e21c440a7e6c9c28b087a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.155.0/atlas-linux-aarch64.tar.gz"
      sha256 "a97ac803db44fe4cb08b365eb2905862df280c18c8f91aa926f2bf28c51c3d66"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.155.0/atlas-linux-x86_64.tar.gz"
      sha256 "9d58a9e38bcd1adf3bace029c78c1685f8b291ce2addb994b3d03eba8d00d296"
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
