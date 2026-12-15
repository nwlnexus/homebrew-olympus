class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.144.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.144.0/atlas-darwin-aarch64.tar.gz"
      sha256 "73b5c89502d3673512df62bfc0af894ecf69be27ab672b17dd027c40a1ee78ea"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.144.0/atlas-darwin-x86_64.tar.gz"
      sha256 "90796e2b8a55cbb4bf1df4c4f67a1cbe9d0996f915a06dab22f9eec3b82a9dc7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.144.0/atlas-linux-aarch64.tar.gz"
      sha256 "ae941458bea644a5ed6d5fb247582ba345c5fed51aa6a57e3e3da9abcb84531e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.144.0/atlas-linux-x86_64.tar.gz"
      sha256 "106b1b0e4ab2db089798a6513bc65d864d090b44e9694efef7371ee1e28046f8"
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
