class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.152.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.1/atlas-darwin-aarch64.tar.gz"
      sha256 "031a193b685636861c57e416b5af0e89b7e274b3896ad9a5f7040f0ba1df560a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.1/atlas-darwin-x86_64.tar.gz"
      sha256 "e34e43a1a5dafe79c1a689705276af884bf7d889ebd740496271057ca376b120"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.1/atlas-linux-aarch64.tar.gz"
      sha256 "f7de79c94a4db86ffe32e37dde83d8847d211de063cdb13f1680015f01d69d0b"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.152.1/atlas-linux-x86_64.tar.gz"
      sha256 "0e8e50776024fa75b368a47e17a5915a9b349484538c4ef5dd290d12361d7dce"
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
