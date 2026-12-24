class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.189.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.189.0/atlas-darwin-aarch64.tar.gz"
      sha256 "e62bd10fbb93291348ec1c5115780f9dae074e89c985cfa282cacd9beb4accec"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.189.0/atlas-darwin-x86_64.tar.gz"
      sha256 "a706f2d84be53c3f9354e2d2638aa176e7ba2f187dfe33dc593685a805eea973"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.189.0/atlas-linux-aarch64.tar.gz"
      sha256 "583e0fc22784751c70f0fe6d8d9d57c64126106678b8ac7bfe5b56a3ad1f30dc"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.189.0/atlas-linux-x86_64.tar.gz"
      sha256 "5dde91f2d836c5df344016bd989c9880317999c2d578a4c3d1b3344a1c2d8ddd"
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
