class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.195.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.195.0/atlas-darwin-aarch64.tar.gz"
      sha256 "e001a8b9604473ca7f8bfff5caad3cf4fd6c3842e43c07fbdcee039118d1d8b3"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.195.0/atlas-darwin-x86_64.tar.gz"
      sha256 "213e1da850c9640db82624cc0eab2ba82eb2d71a1d5ec915fab1e70c4bf635f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.195.0/atlas-linux-aarch64.tar.gz"
      sha256 "f66272ff6d75538da1ea9719f4a50acd69e0d450ef70fae8e1c73e7966972146"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.195.0/atlas-linux-x86_64.tar.gz"
      sha256 "89f3ae55e46d40b74ef06604fbe56ad05731bcd46226acc00f873bd4a1b515c9"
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
