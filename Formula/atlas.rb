class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.163.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.163.0/atlas-darwin-aarch64.tar.gz"
      sha256 "9b77325b29369325964192e6e71421348e0fe6699def93fb0c7611a9487903c5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.163.0/atlas-darwin-x86_64.tar.gz"
      sha256 "f668f95a6276075760539c7e50a551c923dd3367648c8591cecfc4ac4d8ed51e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.163.0/atlas-linux-aarch64.tar.gz"
      sha256 "b5423a285df63936177d6d0e98058d118f91aba39e4ed93898a15036ded2d45b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.163.0/atlas-linux-x86_64.tar.gz"
      sha256 "2ea142c403fb3a5ffaa547abaf3991e54dacab14f77f92060372d21584e183e1"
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
