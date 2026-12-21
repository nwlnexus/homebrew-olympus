class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.166.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.166.0/atlas-darwin-aarch64.tar.gz"
      sha256 "c485ab3be72f26ca9c176f03bf98efb24a2f88a31d51f93b1a4e9e4ce3827971"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.166.0/atlas-darwin-x86_64.tar.gz"
      sha256 "4809d0950a9a0d475021e7bfe9b64c6a892b46010c8c96f73e4dd5170abb03a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.166.0/atlas-linux-aarch64.tar.gz"
      sha256 "8e0276be9dc75ac8ce26a8eb9a340b25eb3f134ad3ca1a41e20a6720b8e69635"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.166.0/atlas-linux-x86_64.tar.gz"
      sha256 "12e2876d66b04df307c755f28b2c3c8b9a445c564059505eb65c91c4074ee700"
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
