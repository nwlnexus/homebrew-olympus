class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.192.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.192.0/atlas-darwin-aarch64.tar.gz"
      sha256 "5c10cf48555b4bda950ad48cab6b9fa434a5fffa35fb55753ebc5b9f78e810e9"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.192.0/atlas-darwin-x86_64.tar.gz"
      sha256 "0e5df3fc8fa9ecb4e41ef6562b0a58a4e2fad2ca146b1c4afa58fde4c97c8291"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.192.0/atlas-linux-aarch64.tar.gz"
      sha256 "bc332953c19ea684acd2da1228670677bb4d8d7c951ffa5c0998f12541a41160"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.192.0/atlas-linux-x86_64.tar.gz"
      sha256 "b3b1870082c00499994294c9a834f4f739c8c2a2f115e73ba12a2b911b22f8f0"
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
