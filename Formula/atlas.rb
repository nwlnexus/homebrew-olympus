class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.129.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.1/atlas-darwin-aarch64.tar.gz"
      sha256 "d10c6c2de2f557c391ff766524779ecb8e16b0c29c229337b066e2581bbac8c9"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.1/atlas-darwin-x86_64.tar.gz"
      sha256 "f66687206a6c840ea3a36cbd963e8717d29b081b91cad85cd2c62fd4f4f3c6c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.1/atlas-linux-aarch64.tar.gz"
      sha256 "0363608317f841945b5c73b6f4ffc28d4d1e2e6adcc3aa28f55ad2ee834de366"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.129.1/atlas-linux-x86_64.tar.gz"
      sha256 "93aaa0492b4ca14418de1609ae5091a00bbf9b62ad2bcefa917427638d0396aa"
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
