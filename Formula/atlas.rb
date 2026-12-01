class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.127.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.127.0/atlas-darwin-aarch64.tar.gz"
      sha256 "3d801f5323a55af032e5597dee380b72823aeff5608e58ac98bc111ee1bbcb89"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.127.0/atlas-darwin-x86_64.tar.gz"
      sha256 "14ac5d36f9b110b239b817dccfb8fe97f727a3ccca03b543c1b8aa2f163c27de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.127.0/atlas-linux-aarch64.tar.gz"
      sha256 "5a9fde2a60902e519e7893a50fa400510f913e4f33144910455f312b83829df7"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.127.0/atlas-linux-x86_64.tar.gz"
      sha256 "97c9da8ac4ede08dda33497f31b23111ffafc1d414e5c8099e1b5c15e3baf930"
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
