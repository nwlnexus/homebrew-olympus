class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.125.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.1/atlas-darwin-aarch64.tar.gz"
      sha256 "3b79483b8f4616a8a83f414f22335fcb802f90ba162e35d1a3ed65b3dff38bc5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.1/atlas-darwin-x86_64.tar.gz"
      sha256 "927e1daaab3767f432af9918c5efd198a6bb231d8c984679bbca4e41bcaabc3d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.1/atlas-linux-aarch64.tar.gz"
      sha256 "c36b97f6a5753835d263a1c445b9360927624c24513746faccc230575503f252"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.125.1/atlas-linux-x86_64.tar.gz"
      sha256 "13630a1f741c31c2ac7340ea675b887e648a05be2e76986b39d24518d334d7c4"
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
