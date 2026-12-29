class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.197.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.197.0/atlas-darwin-aarch64.tar.gz"
      sha256 "9dcf4c8a309cc44e66e47db0a2db8f85d56fdd681a378f7befc260038201a47a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.197.0/atlas-darwin-x86_64.tar.gz"
      sha256 "0d191d189e6d10f13cc2ef5047ad423710a0b63b549490ac9bb5a87b4f5c84e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.197.0/atlas-linux-aarch64.tar.gz"
      sha256 "7fdd923f5e80933ccebcf829303c8a6f5a02e1b1f33f0a0d5d808c2d461e80d8"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.197.0/atlas-linux-x86_64.tar.gz"
      sha256 "a0d4057929c87421c28a202fdfa652da8b04aeeae2162b1225683f87cbe4e876"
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
