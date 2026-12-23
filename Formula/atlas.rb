class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.186.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.186.0/atlas-darwin-aarch64.tar.gz"
      sha256 "df340aa7508cf37e63d3d2517f9ca3917ed2097e1b1a2452daafa4d777256e65"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.186.0/atlas-darwin-x86_64.tar.gz"
      sha256 "87c4d07b0689aa47021cad1d980cca7873bd62d08f1c7cb2756814c86f5b6987"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.186.0/atlas-linux-aarch64.tar.gz"
      sha256 "c1bbad3014fa252296cb13a587b675ff3459aef4ac3344126c1e5bb0526c2892"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.186.0/atlas-linux-x86_64.tar.gz"
      sha256 "9dd8ac3204b5db7955f1b0b8f792354e74795c06d9876e38fe2a5f131cc501db"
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
