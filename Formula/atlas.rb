class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.167.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.167.0/atlas-darwin-aarch64.tar.gz"
      sha256 "ee09418fc0575d4f14b36f08db2309cbaa9416683cc48c321dfc5625c4c9a2a7"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.167.0/atlas-darwin-x86_64.tar.gz"
      sha256 "6b8471d040dfc2777b7f140f304baa8bad73c55e6d0682658feb3f5d1ce7e768"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.167.0/atlas-linux-aarch64.tar.gz"
      sha256 "a6b339619457b3436bbb86471d8bd6c8133069e326d3f247cfa57ab181ff31c4"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.167.0/atlas-linux-x86_64.tar.gz"
      sha256 "0945ec3ced57b5ca1cb0c7487a2a59339e39bfa329280d03ac97d48f5fdaf2a1"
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
