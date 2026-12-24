class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.187.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.187.0/atlas-darwin-aarch64.tar.gz"
      sha256 "af66dde7a657ca71dc785ecc1f68b0040e521a14809a6507ef0d5aeef5c348b5"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.187.0/atlas-darwin-x86_64.tar.gz"
      sha256 "82fff046fae63f589337cf5c467ece1f2a5ea547a6350c905ffb8e4adb488479"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.187.0/atlas-linux-aarch64.tar.gz"
      sha256 "0a256c79cc682a07ed3efa9f22e0609eae8fd895e7628cb9f340c31a26431d2a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.187.0/atlas-linux-x86_64.tar.gz"
      sha256 "4328ec29ea50fe6dfc599cf5397cb2007855c895e0d64fc481cced2d1af5f36c"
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
