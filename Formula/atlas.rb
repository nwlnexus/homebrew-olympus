class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.159.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.159.0/atlas-darwin-aarch64.tar.gz"
      sha256 "2c43488b48d99240d14d3774c9ec3d6d4ddd0610b837b8f16292e1bd58c60b54"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.159.0/atlas-darwin-x86_64.tar.gz"
      sha256 "78b62300819adceb24d928a042ad52ce008a8bbe74f7277eba59675f118c37c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.159.0/atlas-linux-aarch64.tar.gz"
      sha256 "08b821181993f0e1ba3608a5088748ac134a72954f78f2d73e720f0f217575f1"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.159.0/atlas-linux-x86_64.tar.gz"
      sha256 "915ca6bdf86268b72042d1f65655245a488500615382ab50f4dc379845f1c0da"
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
