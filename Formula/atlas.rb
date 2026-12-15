class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.150.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.1/atlas-darwin-aarch64.tar.gz"
      sha256 "1dbb833e09c50b119a0d28396ebda4599e3ce99585b138814edfccb05c40e976"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.1/atlas-darwin-x86_64.tar.gz"
      sha256 "22468095df521cf99202917bc863840f082cfe7ae121569f9bb4dd3cde86a69c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.1/atlas-linux-aarch64.tar.gz"
      sha256 "a70c767cdbde24392f6b6dfdd1037a9ce538d2604ab54643fe4d156cfd98b87f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.1/atlas-linux-x86_64.tar.gz"
      sha256 "b1a559c2774c12f42e87dc2ca932fa1e344f4aaf4cfbe4792e40ed670eee8027"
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
