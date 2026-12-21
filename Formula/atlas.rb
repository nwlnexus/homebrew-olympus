class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.170.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.170.0/atlas-darwin-aarch64.tar.gz"
      sha256 "8b33a4b5f8a5bfb9f33e4c33cc1401835cad23bd930fc22e319398464fd61dba"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.170.0/atlas-darwin-x86_64.tar.gz"
      sha256 "8ed863f0f154648e58fa45e8857019a9e82af892d01849702b6998046c8d9e60"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.170.0/atlas-linux-aarch64.tar.gz"
      sha256 "b9942946c479733b96ce6c068bdc53874ba8e935b1cce03042f5dd32223bee00"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.170.0/atlas-linux-x86_64.tar.gz"
      sha256 "f8332ae80d821ad46ee5bd41bc8183bf461d5ced8deb3669f26c512b1e55504e"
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
