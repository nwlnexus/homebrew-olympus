class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.168.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.168.0/atlas-darwin-aarch64.tar.gz"
      sha256 "4e007b754635dbf007949d6164a88d61c7dafd9bdb225b12fece00e31bf8ed70"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.168.0/atlas-darwin-x86_64.tar.gz"
      sha256 "e15de5f760f25daf6d16ab92f8ff609f6997008e6d1bf27a03384bff8b5507e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.168.0/atlas-linux-aarch64.tar.gz"
      sha256 "2914838d9577e34d3cad1e12969fefe68220736aab38935ead5b7c587d312897"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.168.0/atlas-linux-x86_64.tar.gz"
      sha256 "35cbb2514b656804d8f0fc919224170a922b40abc7dbee60ead6167e3fc5e16f"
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
