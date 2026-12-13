class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.134.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.134.0/atlas-darwin-aarch64.tar.gz"
      sha256 "ac1dc231d2e25c33fa96172fc0c74e6936943e5f26ff62064ed7f6bbc149f82e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.134.0/atlas-darwin-x86_64.tar.gz"
      sha256 "4cbd59571a234a78784c76c05b35cd3258366350e3dcc7b4c82066fa055d87a2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.134.0/atlas-linux-aarch64.tar.gz"
      sha256 "b3d3354db7acc9d543b2f5ba1e308f1d53de1cccf506cf660f4d04b984c7aa96"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.134.0/atlas-linux-x86_64.tar.gz"
      sha256 "1e1e5eb71c418371669eff7823c6a6f3224a26d4f6cd9daca72ba9559fdb283f"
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
