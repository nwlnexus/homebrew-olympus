class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.178.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.178.0/atlas-darwin-aarch64.tar.gz"
      sha256 "2b8495ad74e1b07d5164503b91809a5ab8034287bf92e149fa23ee3d50f3ff9e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.178.0/atlas-darwin-x86_64.tar.gz"
      sha256 "fe1f2d2646009a5f1c09ed4a1d9f81ca1e1b97505b19fa92668d550207786897"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.178.0/atlas-linux-aarch64.tar.gz"
      sha256 "cd624cd391639fe4c3ddeed73d170cbb7e3bf810b39615f21b32fbbb2ba048e2"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.178.0/atlas-linux-x86_64.tar.gz"
      sha256 "3841f54750413b299bc847a1e2a1a3718222abf6fd9a3975914aa97bb3f0c967"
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
