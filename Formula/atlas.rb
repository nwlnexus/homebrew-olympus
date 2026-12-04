class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.131.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.1/atlas-darwin-aarch64.tar.gz"
      sha256 "464ade04c1a491674f87d3fa1fe990809bb1dbf74e1b1a4cb70d693d9c7443f1"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.1/atlas-darwin-x86_64.tar.gz"
      sha256 "b25bd015e0baf6d8c8daed2a6c4defa3c530eb9cc3bedcc2621728172d3fc281"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.1/atlas-linux-aarch64.tar.gz"
      sha256 "1a383662b75ef373ca35601934b253b4df3005af8ef6df823e4cb575b0ed605d"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.1/atlas-linux-x86_64.tar.gz"
      sha256 "9ac9739ac5683cc63c419b2a55de7ebdd0bb930fec70dac1b0dc6ab2ab6c7121"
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
