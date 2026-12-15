class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.150.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.0/atlas-darwin-aarch64.tar.gz"
      sha256 "a9e4e0ef68ca51f889055045f393722785f9c598e409a833a38ef88d5ccacd78"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.0/atlas-darwin-x86_64.tar.gz"
      sha256 "b50ff4ded541ff464160ac640e8a1c82fd67dd27ebb790f9a6053537c345e3bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.0/atlas-linux-aarch64.tar.gz"
      sha256 "6728124ab2887d122288dd98e5e4d4e4d0ce0112e41a298a66a92bf795f812df"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.150.0/atlas-linux-x86_64.tar.gz"
      sha256 "8fa22e361619f355ee63881fe3a8ff8e0965fdcc0289456630a11b352eb7e3d8"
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
