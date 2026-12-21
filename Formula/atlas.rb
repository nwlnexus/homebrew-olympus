class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.173.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.173.0/atlas-darwin-aarch64.tar.gz"
      sha256 "3797b8f2a889a306dfa73476e208a839024035324fe250bc457f7afc4df6c2e4"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.173.0/atlas-darwin-x86_64.tar.gz"
      sha256 "b806ef9fac9d2012dae0cfc950051291bfdb0c76f2c50e91edd07cc3494520dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.173.0/atlas-linux-aarch64.tar.gz"
      sha256 "f538e1cecade3b9f099d966796906a258696fc28a7a9abeef587636c988bbe7f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.173.0/atlas-linux-x86_64.tar.gz"
      sha256 "22a124d9c8827a42609e79f16e23d04efec49047721a3c86b5b5f6bf8d8c0a93"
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
