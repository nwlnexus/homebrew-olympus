class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.153.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.2/atlas-darwin-aarch64.tar.gz"
      sha256 "0e955c4594b566b31d363284d5df741fdd85a73a8870fef4e7596f44a605757e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.2/atlas-darwin-x86_64.tar.gz"
      sha256 "a20753659bbe221047b8eedf9e8a45951a121b9dae269c66919947835dc03c28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.2/atlas-linux-aarch64.tar.gz"
      sha256 "36010cf2fe597734305d0b12ccbab4781ae91669051799b6784e6e96e7261fbb"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.2/atlas-linux-x86_64.tar.gz"
      sha256 "3c3f03ab7763dbca0a3dcc31776a3ffcc123d5c9fb19c8af6d157b95212ff40a"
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
