class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.175.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.175.0/atlas-darwin-aarch64.tar.gz"
      sha256 "60eda745425fec0be4dece57d5756f48e0362f7741870023bf5e94659e05a431"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.175.0/atlas-darwin-x86_64.tar.gz"
      sha256 "4ab932115f48b4186864cd3d82bf0df14183abf27ee5b4bcb0675e50db095c2f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.175.0/atlas-linux-aarch64.tar.gz"
      sha256 "86d7f975b56a2935acd9dcdf16e58d8d2f2aa0dbb33bbe3c6bef02d940036300"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.175.0/atlas-linux-x86_64.tar.gz"
      sha256 "4dcd3cd96754f34f91f1268c419cfe8de5ca4d9b725bc08194292375a94ef59f"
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
