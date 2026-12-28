class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.196.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.196.0/atlas-darwin-aarch64.tar.gz"
      sha256 "5acb3c387eefed04db9c510fe282a264319232c4ccd4427fa151e40013b66c4b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.196.0/atlas-darwin-x86_64.tar.gz"
      sha256 "ce533538d3663810a4111ae2527b372c9270299e41f6b34b61685f251a1f58e8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.196.0/atlas-linux-aarch64.tar.gz"
      sha256 "08e9da6f1c84695d52a18cbbfeb7c39cefb57c351a5bb0c924b430672ab3eb6e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.196.0/atlas-linux-x86_64.tar.gz"
      sha256 "6621c71865ea3190476b87cdd7bcf236ccf6d0ce30e8ee7f459e8c64383108f9"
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
