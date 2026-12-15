class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.143.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.143.0/atlas-darwin-aarch64.tar.gz"
      sha256 "f3b5ba2454092c9159ffc581b4c20f46c97705bfe37f156e02a2cd15dd4c1d16"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.143.0/atlas-darwin-x86_64.tar.gz"
      sha256 "1fabe96530567abf60aa190b532de4d734ba9a7983ba58f3b00bd395f242796d"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.143.0/atlas-linux-aarch64.tar.gz"
      sha256 "a882fd01440b69ad65c314d2632560446cc0c20f64389cdb60387599058ba2c2"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.143.0/atlas-linux-x86_64.tar.gz"
      sha256 "76d9869878a877795a9ecc80f71f7170d322ef232ea729c0fb334662402f59b2"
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
