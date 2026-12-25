class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.190.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.190.0/atlas-darwin-aarch64.tar.gz"
      sha256 "e679cac479e76b7e32294f6dfd7d8290364cbd3e13d44f15c24500f4a1427a05"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.190.0/atlas-darwin-x86_64.tar.gz"
      sha256 "39314a369555beed5b6780f9664a51c83e7a7810c66ffc114c599e9013465e25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.190.0/atlas-linux-aarch64.tar.gz"
      sha256 "acf49c2ef64f92a239ef559a9d1faddffe2330f718fd464f7af971db08fe0839"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.190.0/atlas-linux-x86_64.tar.gz"
      sha256 "0573a0d1f12b58b628c4efc5497e5fc89b5d62cb05d172006ce8b321afc45798"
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
