class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.139.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.0/atlas-darwin-aarch64.tar.gz"
      sha256 "395c7e6639d9bba3d841d45dab5fa34cdffabe35fe6739716cb0cb9ee42c0f9b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.0/atlas-darwin-x86_64.tar.gz"
      sha256 "618ababdcb2d71c0beef816691209595b6068a86cd4ab1da693f4dadc3764603"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.0/atlas-linux-aarch64.tar.gz"
      sha256 "8cd5a2b8502ca8f6792a3ab7fff07cbcc7e06cd589b614a3022e9b47e359c121"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.139.0/atlas-linux-x86_64.tar.gz"
      sha256 "d9d167a1d351054cac08c8fcc6212aa442a44e17ba30e1513482486d4ba19669"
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
