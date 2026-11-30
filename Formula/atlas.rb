class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.124.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.124.0/atlas-darwin-aarch64.tar.gz"
      sha256 "cde5da573d9a6adca2203eb54fd46370f93ccead375a16b9f849f59c8c10e268"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.124.0/atlas-darwin-x86_64.tar.gz"
      sha256 "bad10fdd4c5c3555ed13896dbaadcd492d25bc0439a0b67d663d115d1ee38c18"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.124.0/atlas-linux-aarch64.tar.gz"
      sha256 "1e9a9625374e64a64e379f45f1929b50e8d4dbdf6d5e12012735d230bd6ead21"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.124.0/atlas-linux-x86_64.tar.gz"
      sha256 "456d57848076755ab99e89c9a507955588142895b7a4249215a2af7ea27fa059"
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
