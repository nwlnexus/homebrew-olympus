class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.142.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.142.0/atlas-darwin-aarch64.tar.gz"
      sha256 "6b2957c5f87d55f465e4f6d5577d7698ad16d3a40fa17db41f7b346b178def40"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.142.0/atlas-darwin-x86_64.tar.gz"
      sha256 "64ce4e5891a856ec8169537534c35934b1b6e5638a19089d52cab81ab908dbc5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.142.0/atlas-linux-aarch64.tar.gz"
      sha256 "a89bfa0fff706939f0124ab21dfa9f0fbde0b46818e047c6a6433f016d1196c2"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.142.0/atlas-linux-x86_64.tar.gz"
      sha256 "59b26425218cf2032e26ca419c311c4fbcb9166281470ba5c8830c8abecaeed2"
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
