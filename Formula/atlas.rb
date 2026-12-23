class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.184.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.184.0/atlas-darwin-aarch64.tar.gz"
      sha256 "3baca4458aae5fa1a56c8a142693f9da8ae4164c446f399ebdf919eaf48ae65e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.184.0/atlas-darwin-x86_64.tar.gz"
      sha256 "18dd4b297ad824de0150933c7e6fc5b8c1b4bd94c09e34edeab59939a71c8f47"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.184.0/atlas-linux-aarch64.tar.gz"
      sha256 "9a3be642a416670ce695031edcaf6b518b0156de1137c3916ea0d85547ab2ca6"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.184.0/atlas-linux-x86_64.tar.gz"
      sha256 "0fbfe7eef29c41cd16e21bd4363c2872cc7b8c5b384c6f6c03d2c48f1a5686a9"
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
