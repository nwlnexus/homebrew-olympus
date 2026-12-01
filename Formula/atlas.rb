class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.126.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.126.0/atlas-darwin-aarch64.tar.gz"
      sha256 "b007ba67e1b14af5da3932d0dec6cf94d7892f29d58203f567eebd2c4a4c3a37"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.126.0/atlas-darwin-x86_64.tar.gz"
      sha256 "9982c848534f9d2d71e771a0bcec284a8b6a3afaa5be283a4b66f081f95eb312"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.126.0/atlas-linux-aarch64.tar.gz"
      sha256 "f3ff18df1afc5a2a7228e7e5a4dbbb5d3fdcdbfc996495823ce13119045a7b41"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.126.0/atlas-linux-x86_64.tar.gz"
      sha256 "4fe9c1d2986c1cc8e95436c3df0b75c400e9d02603705aa33c7a00feba88ec4a"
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
