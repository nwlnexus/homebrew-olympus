class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.132.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.132.0/atlas-darwin-aarch64.tar.gz"
      sha256 "40012d5c13aa35b2bfd656809cf1269a73c8661151c1f8c7895416e8abdee5b1"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.132.0/atlas-darwin-x86_64.tar.gz"
      sha256 "03aafe623a9f4b052c0de12b3ff1ab0f37c3ceeeb432b5430505db7058db2dd0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.132.0/atlas-linux-aarch64.tar.gz"
      sha256 "6d4676948bc242f041770886821165c5046911d72fb666766e093a3421110467"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.132.0/atlas-linux-x86_64.tar.gz"
      sha256 "6e0f4ad0c765b84e73d9584737702bb9857cb7b21e9cbfd46e2e902d461cddae"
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
