class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.138.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.138.0/atlas-darwin-aarch64.tar.gz"
      sha256 "f551de3cc757625d8834b47c17c7661e4f42f3db0a081646011c6fb718f93a7b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.138.0/atlas-darwin-x86_64.tar.gz"
      sha256 "481af997b928e38e77dd2f18a4f8eb1763503d5535e606bed7e3c348462d1b09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.138.0/atlas-linux-aarch64.tar.gz"
      sha256 "d27507e608ea9caa2c661af7c09acffed16b275ee9515c9720aac882abcf49e4"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.138.0/atlas-linux-x86_64.tar.gz"
      sha256 "edbb1c77f2e59ec788c31b303b13fe3d9588666fa338784c92aeaee6458b6c47"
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
