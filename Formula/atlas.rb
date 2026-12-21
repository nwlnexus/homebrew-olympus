class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.165.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.0/atlas-darwin-aarch64.tar.gz"
      sha256 "e1285bbfe3e0aea9e3ca2c49c74ce704597fb4a45b377f6923bb4d1f99e0e3f0"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.0/atlas-darwin-x86_64.tar.gz"
      sha256 "9e10fdb482b4c9cd3d6ecaf7cfd57c1b96d30a933ce7815f397ce81180c7cd45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.0/atlas-linux-aarch64.tar.gz"
      sha256 "8758a5ad9d51a1d12c6fc9eaee3608b440a8e39a46c24e4acf3a30d000b11475"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.0/atlas-linux-x86_64.tar.gz"
      sha256 "5b8bd42baaf254ec0a2a6adbb32279e3c6b7abe2a3356b7cbb5d53f6b4eeaf11"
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
