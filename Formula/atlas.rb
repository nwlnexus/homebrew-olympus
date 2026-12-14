class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.139.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.2/atlas-darwin-aarch64.tar.gz"
      sha256 "ff01249f5106add85b6dc0fd961b0782b357a297978551a7d3df4e5ef9e5475b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.2/atlas-darwin-x86_64.tar.gz"
      sha256 "397a4343d5ecc2e4ae992accc5d9368e88bce92039991ced5203097f1d6e429f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.2/atlas-linux-aarch64.tar.gz"
      sha256 "2bda365ca6dd9022b48858113a37f2e80d7222e7933997ee207cf29e9193c2e0"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.2/atlas-linux-x86_64.tar.gz"
      sha256 "f343302285fa846cfee5c04f152f58b00bba52a8a70691d55aa67cbded9ed046"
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
