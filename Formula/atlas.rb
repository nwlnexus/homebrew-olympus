class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.133.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.133.0/atlas-darwin-aarch64.tar.gz"
      sha256 "3256fbbd8792d81badae2e3087939335dec8e044c3a47df8a4aa8f27391a26fe"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.133.0/atlas-darwin-x86_64.tar.gz"
      sha256 "a871c48096ab5cf4834f0e438d671765d2bc6d999f0e40cc7d83ece599b9cab3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.133.0/atlas-linux-aarch64.tar.gz"
      sha256 "f5f856a936aba4123fdfddd49e442fc56783152936ef22d84e096b31dff42025"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.133.0/atlas-linux-x86_64.tar.gz"
      sha256 "d74ed119e920376dad62a86e2b1a2271c83724316347dc180f25334ed3a13e9b"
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
