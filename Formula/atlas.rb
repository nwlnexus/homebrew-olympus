class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.171.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.171.0/atlas-darwin-aarch64.tar.gz"
      sha256 "0e5bb0149a7e756fc72e044b5304fa513c50180b4e0f856b29ad6ec6574acee7"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.171.0/atlas-darwin-x86_64.tar.gz"
      sha256 "719540e850d5af2452fc7a148fc69f7665d5e9feb9b329ecb13d21c4fa83e47b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.171.0/atlas-linux-aarch64.tar.gz"
      sha256 "9dac89f610d61c3daa23c0b18c30e43070c8d4f2158e2062c69d471093723040"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.171.0/atlas-linux-x86_64.tar.gz"
      sha256 "faccbc6d2a36d1587ac9a5a8c70d4b15687e2d2218530e1726f5f5631085e306"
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
