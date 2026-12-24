class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.188.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.188.0/atlas-darwin-aarch64.tar.gz"
      sha256 "b7ca9416aae95fc837b6b0f8afc8fb3906c49549708d33728ed10e5757979409"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.188.0/atlas-darwin-x86_64.tar.gz"
      sha256 "ddcbf4f293f5ed8158075e73786e1933ada8eaf0f88fa9d988e4622ef34401ed"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.188.0/atlas-linux-aarch64.tar.gz"
      sha256 "dd2c485c75e9f8926d1d2eeaf3c411635909575704ec4f9eb44fc33868254fe7"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.188.0/atlas-linux-x86_64.tar.gz"
      sha256 "69676df0ca9485cd94451fe07d41d9c43dad47396ed7609ecf1bc8b38096cecc"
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
