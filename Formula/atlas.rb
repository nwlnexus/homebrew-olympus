class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.180.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.1/atlas-darwin-aarch64.tar.gz"
      sha256 "0b06c96c161405e716544df69495f0f6023a227d3ead0bebc53858d688ed65eb"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.1/atlas-darwin-x86_64.tar.gz"
      sha256 "355305ad86e82f72e4261e9411766a196b3e17a54985cb411f7bd90567d83c8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.1/atlas-linux-aarch64.tar.gz"
      sha256 "d18f7a8787fe6d0df5922d62b4ac236803c413c7b90f4fdbe11d068b9058e24f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.1/atlas-linux-x86_64.tar.gz"
      sha256 "5c017d7bd211ab364c0fcab9bc929a4df33a7ca7abdec771f0cb46a70c32321c"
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
