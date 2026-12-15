class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.151.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.151.0/atlas-darwin-aarch64.tar.gz"
      sha256 "615a8ef3e7940b407a6b2fec4ddf1a05970620c44ecc965f8bd67ca2c082c5ef"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.151.0/atlas-darwin-x86_64.tar.gz"
      sha256 "1651679ad218cb82b74adc5014ad69edd4b38b9345eddf0211b29c937ab2a3a4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.151.0/atlas-linux-aarch64.tar.gz"
      sha256 "a21a6809dd9e35019f47f4f001ef0192abc4997839944c6e6d97322392f1490e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.151.0/atlas-linux-x86_64.tar.gz"
      sha256 "f23a6de70da93378bdd55ddab5c643c82f3181d0fcb1fcec27cfb2c9da9e191e"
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
