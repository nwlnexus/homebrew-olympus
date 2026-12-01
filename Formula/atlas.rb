class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.129.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.0/atlas-darwin-aarch64.tar.gz"
      sha256 "f4686d7fdbd6eace9b33601460b69d7538b103302e867dc06bc62d17bf7dcca9"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.0/atlas-darwin-x86_64.tar.gz"
      sha256 "c98f1603f1e11c25db7efea4d20dde16b28549e6b29a541c484e23eefed1e1b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.0/atlas-linux-aarch64.tar.gz"
      sha256 "4b0420a2b4ac1b97eadfcaaeb3df7989e6c216686c7e5ae1b9f3a1c598ed6301"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.0/atlas-linux-x86_64.tar.gz"
      sha256 "259758a2ad3ecc8a6b973771e5a5dad3e8a5f7f99534d821c774f8e56bd7fdbe"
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
