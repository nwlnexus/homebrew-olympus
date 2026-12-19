class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.153.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.1/atlas-darwin-aarch64.tar.gz"
      sha256 "e86b185de3170f75e94c920eb64057598a9ff8cad1a8cd47b31e587dc6187a1f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.1/atlas-darwin-x86_64.tar.gz"
      sha256 "349c859e38acd8912449a7aa9781dab4809882bc80b4d0281ea9051703daf1c6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.1/atlas-linux-aarch64.tar.gz"
      sha256 "e97b8c60e43cb057ba424a3b746be10a5c04fd2a12149e48e6d62f40f603aedf"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.1/atlas-linux-x86_64.tar.gz"
      sha256 "cdc347aa0b3664fcc70b7ca197b92dd9b17317a01be1d65bb5f84735a4c4fa54"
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
