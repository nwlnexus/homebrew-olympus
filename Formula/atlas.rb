class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.193.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.193.0/atlas-darwin-aarch64.tar.gz"
      sha256 "daa91c1f5e9934270731f38fdaf738a0e8e59ddf11179b9535f7ea9cd42e7bf8"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.193.0/atlas-darwin-x86_64.tar.gz"
      sha256 "d1271f6278d934624a864b9c8b82cca74d7dd69e024e33966a1ea5cebb36e1de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.193.0/atlas-linux-aarch64.tar.gz"
      sha256 "c6757508e7addfb9c3bc2dcb745abefcf52a4cf6e7cdb830901c14e7520fd197"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.193.0/atlas-linux-x86_64.tar.gz"
      sha256 "1b0f364e61baff6ff5e4cec32603ec97a7d56239f2019ad18b7d503da3b7475e"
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
