class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.153.3"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.3/atlas-darwin-aarch64.tar.gz"
      sha256 "9fc1e34dcf46c0c68d5c925b9498759ee8870abefca37d7a8aefd12327beda57"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.3/atlas-darwin-x86_64.tar.gz"
      sha256 "66cbdc7908840dca4d559a9b37777e23d7b7c8ab36f7f514ed9b6106a05bbb2e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.3/atlas-linux-aarch64.tar.gz"
      sha256 "f73b266f9c66f43e0566320bc730c0842e075386cbd299259d237b1245606242"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.153.3/atlas-linux-x86_64.tar.gz"
      sha256 "f0d9d59b1d5b33ce94d36fb1444df9bc6fdd5907147588385a21e446c13fc8e7"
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
