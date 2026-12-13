class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.135.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.0/atlas-darwin-aarch64.tar.gz"
      sha256 "60ec83692d18181816c55098412ea8e10c79a85c91f2d788140d88fb44afadc7"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.0/atlas-darwin-x86_64.tar.gz"
      sha256 "bc63644489a51ce3abb7ecabbdceba9679b11a0d5af41e027a2d8752a61e9aac"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.0/atlas-linux-aarch64.tar.gz"
      sha256 "d7e92b36db99b43c84ed60e4b164e05fd37a4fc3a083bf93a568d48b46a23d4e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.0/atlas-linux-x86_64.tar.gz"
      sha256 "eb0857398fa5bf90ad529b14017158cbd900cbea2c73986c554c41b09bb6f329"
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
