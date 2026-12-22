class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.180.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.0/atlas-darwin-aarch64.tar.gz"
      sha256 "ee8e9a20fdaf1362a423f8197dc60c3c2c3d9e0dfb3180d2f91805b4c9d08f57"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.0/atlas-darwin-x86_64.tar.gz"
      sha256 "1eb60d7efe9c20afec256c64f190292edb0bde9b1ca018f3c693a2850d9eabf7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.0/atlas-linux-aarch64.tar.gz"
      sha256 "3c102ec7010ce86c75c80b069f6fb8dad441dbc720eb59f439020da2afb40496"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.180.0/atlas-linux-x86_64.tar.gz"
      sha256 "23d394ad966f80d25007cd3abc050f687fd63415702fed6578f587e9141a2343"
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
