class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.140.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.140.0/atlas-darwin-aarch64.tar.gz"
      sha256 "191114151511711c4a6e3ee555fd56cdc85396b81cd303039338f5dc7d309690"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.140.0/atlas-darwin-x86_64.tar.gz"
      sha256 "885bda19fd15dc592615556279d76c8f07eee33ee93b2e44aa41c83330195103"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.140.0/atlas-linux-aarch64.tar.gz"
      sha256 "1044eb1b4eb8192468c4fed77bb0380c8b30f265e08c0c52dcc3122e8893563e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.140.0/atlas-linux-x86_64.tar.gz"
      sha256 "47ac43064464138e6a2cdcaed74ec2f4c0ec4171ce1c00d7f6da7f2728340be3"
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
