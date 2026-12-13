class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.137.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.137.0/atlas-darwin-aarch64.tar.gz"
      sha256 "e0b2f51de6a24c25f65d8e71463bfacdecea1e8de1808af4245f1db338802799"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.137.0/atlas-darwin-x86_64.tar.gz"
      sha256 "f743cb6436edea08192d7071cb59ee1f42e5f02b4cc587201f77b5e02072b0cd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.137.0/atlas-linux-aarch64.tar.gz"
      sha256 "b9f1576f58ed6e72a1258672717c9785f64932daa239b37e1483e66aa4c7db88"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.137.0/atlas-linux-x86_64.tar.gz"
      sha256 "e045002b268d994e8fe9dfa15177e685671c522659608b50a23e6eddc304c48f"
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
