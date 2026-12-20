class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.154.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.154.0/atlas-darwin-aarch64.tar.gz"
      sha256 "3ed031a7df91674d3f7b8d2532148cb75aedbcebc16ef0f630fffd84db36e23a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.154.0/atlas-darwin-x86_64.tar.gz"
      sha256 "a661bbdc2e63d593a0520f34f7f09bdf59efe6c6b6cdc808873ac4c10c084f6d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.154.0/atlas-linux-aarch64.tar.gz"
      sha256 "2bfc20c75af3d18b81341e2a66c3949b564a3f188c967267e430e0a6d7e3bbfb"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.154.0/atlas-linux-x86_64.tar.gz"
      sha256 "203a78ef96f3ca43b71d0d1caa49f098f9a9d31910d65106823a4f87f521c82b"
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
