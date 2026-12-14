class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.139.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.1/atlas-darwin-aarch64.tar.gz"
      sha256 "97a783c62b90da2fa3c520c6a45c52767b0a45288412043541aa7d5c8c71e814"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.1/atlas-darwin-x86_64.tar.gz"
      sha256 "ebe23b269026f5898e5ce97019b7237afec00ad6a757acb271c153f106f974f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.1/atlas-linux-aarch64.tar.gz"
      sha256 "6b27241af267669a7ed3b17f4cbcd81ea9eaabcb12f34aecad30bffc71bb5a71"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.1/atlas-linux-x86_64.tar.gz"
      sha256 "1642c4211cc0501694061d044c76005e20d2cabbd96e38c7b609160e08bbac5f"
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
