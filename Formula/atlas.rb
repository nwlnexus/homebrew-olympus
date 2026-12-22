class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.181.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.181.0/atlas-darwin-aarch64.tar.gz"
      sha256 "72d3c96ac00896d0592a5501c7137d26b2d8b97b6c7358c3d8e83f1d364af13e"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.181.0/atlas-darwin-x86_64.tar.gz"
      sha256 "cb676fef132956f3b96762aca2953a551baeea43449dae06a941df35935f496b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.181.0/atlas-linux-aarch64.tar.gz"
      sha256 "4b398cb9e0fd5b456122577d202b121b9149cca66b7435a7940748a80bd12cd3"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.181.0/atlas-linux-x86_64.tar.gz"
      sha256 "b65cbddff44dbd566e1bab59908b01c97858225bd9e8b3f5a102942f7990d95c"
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
