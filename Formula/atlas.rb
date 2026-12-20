class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.157.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.157.0/atlas-darwin-aarch64.tar.gz"
      sha256 "706472cf4c6767bb7afb6037481788c5ef40492ed39e19ceba1a8f8852921320"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.157.0/atlas-darwin-x86_64.tar.gz"
      sha256 "c7ecbb054ea90f9a4b6a7542b901fdc72a8c675754f90a9da5911b83c600ad04"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.157.0/atlas-linux-aarch64.tar.gz"
      sha256 "055ff56e74437e1a8b796dbc5437ad488b7c0122eecb6b7ff95aaae8f5719c46"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.157.0/atlas-linux-x86_64.tar.gz"
      sha256 "682245557989764ebf1b9f68a9d1b6fb551af14a24cbc2a44f36282c92a1caf7"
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
