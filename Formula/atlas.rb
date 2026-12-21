class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.165.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.1/atlas-darwin-aarch64.tar.gz"
      sha256 "fafadedb12fdd00777dbbe6b119c90adc7190eb6741be9ac88f74093b43cdd3c"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.1/atlas-darwin-x86_64.tar.gz"
      sha256 "579231d5718b5e4d00e1609fdfd3ca1c69fa6a1dca3d03fdeda16ab1f9702a27"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.1/atlas-linux-aarch64.tar.gz"
      sha256 "ec480b75cbff72d09c2df2d3a2871d7e4f865b965fb481f3ff3415ba331b886e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.165.1/atlas-linux-x86_64.tar.gz"
      sha256 "83b12250eda566f5cacc5b236ff259c80269a6bf609ab9e065e9370b438d6110"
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
