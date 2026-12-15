class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.149.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.149.0/atlas-darwin-aarch64.tar.gz"
      sha256 "1ebcfc428488ca1ac4f093846086f61da65cf5823bb0633e9b56712365ee99e6"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.149.0/atlas-darwin-x86_64.tar.gz"
      sha256 "6acb57b2da147fdbed7767399422d724e0e69fb893a3ba1a95292bcd84016b73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.149.0/atlas-linux-aarch64.tar.gz"
      sha256 "eb0ba785e87c3b05b4f7c9a278032cc9a9782675624080962fcac43455c0eea5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.149.0/atlas-linux-x86_64.tar.gz"
      sha256 "b4f8795f0a6d5998fe57f5ccf3663965b088233d1bd639a25af3dcb7bb69f9ef"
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
