class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.147.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.147.0/atlas-darwin-aarch64.tar.gz"
      sha256 "23818a113a4de9cca8e2575076676d099f0a7a20ea98bd670e5e4b5ec187777f"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.147.0/atlas-darwin-x86_64.tar.gz"
      sha256 "ed899ce985760577de755bf6bf5054fb9eb043a5485d65b894534056fa07d3e4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.147.0/atlas-linux-aarch64.tar.gz"
      sha256 "274dd892ec240b83880ae33b88de140501324e689691b3b231b59e3dd3789bfd"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.147.0/atlas-linux-x86_64.tar.gz"
      sha256 "b2b69f10b96c2cca43c7f96bc9fa21accf92a5b4c5393bd4e3e3c32405852495"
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
