class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.162.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.162.0/atlas-darwin-aarch64.tar.gz"
      sha256 "56b5defd61d04abd921679c8caac39c9ff3ac2bcf98fa2edec742f415d5670c4"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.162.0/atlas-darwin-x86_64.tar.gz"
      sha256 "2460cb940049a9c1e78753c98268a7b5cb61d39bd7395322304d5e0eb3fc3bd7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.162.0/atlas-linux-aarch64.tar.gz"
      sha256 "32650d200cc0b888d259ce7af0c01aba19753e3f9fbf993028b8d2ccf7d1f809"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.162.0/atlas-linux-x86_64.tar.gz"
      sha256 "bd072f4136bf227964da9ddfedd642b0d02ce2e3aae4bd57053f2e1192df84a7"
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
