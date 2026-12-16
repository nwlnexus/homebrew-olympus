class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.152.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.2/atlas-darwin-aarch64.tar.gz"
      sha256 "29548209ec5105dde916f3a00098a396508a405ef0a69516c8bd79bf39474862"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.2/atlas-darwin-x86_64.tar.gz"
      sha256 "9e2f520ffa87de6d9f14b334006032839a0d76ede4897567ae23c7db5affcc0c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.2/atlas-linux-aarch64.tar.gz"
      sha256 "2d667e7aa1031b45b52ab96c6893d128f82ac631ffe71dcc2a92edcb3f8d68ca"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.2/atlas-linux-x86_64.tar.gz"
      sha256 "495fd9465329319dc5493b2bb2511702d1897ce42ff8e77e982f4791e23b1d4b"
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
