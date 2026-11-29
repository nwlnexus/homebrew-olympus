class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.121.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.121.0/atlas-darwin-aarch64.tar.gz"
      sha256 "90988af85eed6a40e87c230132f4c29732ae9eb36b4b4736cd3df15ae454d4dd"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.121.0/atlas-darwin-x86_64.tar.gz"
      sha256 "3d2d596419757b99d02e2bdfc9b2296ceea8b9575913582818e556b81b3029f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.121.0/atlas-linux-aarch64.tar.gz"
      sha256 "cc92f9d840b823429ac1cc62a1c2b2343eb3f99e119de4dc8047da67eb423951"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.121.0/atlas-linux-x86_64.tar.gz"
      sha256 "f6923248c9eff4fea77c00584babbda24b91606ad80834940b19703fd17a2a4d"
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
