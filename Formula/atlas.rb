class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.122.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.122.0/atlas-darwin-aarch64.tar.gz"
      sha256 "925d0103617f4e0d4a83fd8d02fe920d130b776f7a4cffe8c28abe07f8f78f9d"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.122.0/atlas-darwin-x86_64.tar.gz"
      sha256 "c1a90fc79f3ac1dbd59858d7e05c9b570bd05086aeb442958dbdde7899e11c80"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.122.0/atlas-linux-aarch64.tar.gz"
      sha256 "316bf055a52f0cb6e01bd26f48bf061a7f5ca2932c59e9671cc7a896f1db5da0"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.122.0/atlas-linux-x86_64.tar.gz"
      sha256 "a4d7f4cafa21a1866433a06191e9fff175f89d0a10ddd5bdb711a0b4887292ce"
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
