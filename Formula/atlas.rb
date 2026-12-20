class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.158.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.158.0/atlas-darwin-aarch64.tar.gz"
      sha256 "899d6837e03177dfcea40dc02fa1b0b26d1eab74921402b5c7d2a882aaaf0173"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.158.0/atlas-darwin-x86_64.tar.gz"
      sha256 "1b71e50da25ca310d459cb795b1f3a30f0e36bc621493f36ee1ded51a479430a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.158.0/atlas-linux-aarch64.tar.gz"
      sha256 "0afd86dbe8e4e172df49809b9568b665fdf1d3decbff61e23888a29ebb253d1c"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.158.0/atlas-linux-x86_64.tar.gz"
      sha256 "ce4783bc5366ba776bac4b05ff8360f1060d5540a37aa8e1100d6d2f7acba7e7"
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
