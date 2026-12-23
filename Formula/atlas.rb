class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.185.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.185.0/atlas-darwin-aarch64.tar.gz"
      sha256 "693c5e56ea69bbe592d3dfce4fd19825e49e948db7e7ace0d411b035a271b745"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.185.0/atlas-darwin-x86_64.tar.gz"
      sha256 "207960832a0f508910b240f259019a88b689c4d8e1fc12bdcd8730f006c8064a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.185.0/atlas-linux-aarch64.tar.gz"
      sha256 "b956f658835d015a704e09be6301f4ba5a82efcc9a1683afbc83de10af809807"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.185.0/atlas-linux-x86_64.tar.gz"
      sha256 "06e5104292a02db1401faabccd8674f3a079d8f2d0b7340073b068a256bbed65"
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
