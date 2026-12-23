class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.183.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.183.0/atlas-darwin-aarch64.tar.gz"
      sha256 "1d1eeceefaeef8e6e037f4e3f2e90d40efc8fafee74d9e7099dd216562153a64"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.183.0/atlas-darwin-x86_64.tar.gz"
      sha256 "64fdb0c0b620c14d6c257c5a91e64f39b602ebcf5751097ce30a64270618b6c4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.183.0/atlas-linux-aarch64.tar.gz"
      sha256 "a4d73bb0380e08ac37960b47ec7a168cbd85e230317d0c4680357a2410df3441"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.183.0/atlas-linux-x86_64.tar.gz"
      sha256 "021344a50b93213ce5e6c095023792b71efe68aaf6176ec7c89048c98b319e38"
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
