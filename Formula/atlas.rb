class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.135.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.1/atlas-darwin-aarch64.tar.gz"
      sha256 "290ef52163ab26a5776bb51b84ea3f65ee536aa6918e0d043a466d6ef6a11d10"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.1/atlas-darwin-x86_64.tar.gz"
      sha256 "a1e4383294d6dafb4a13b6b61730339da73f70ddbe1108b0a85441f1bb069c09"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.1/atlas-linux-aarch64.tar.gz"
      sha256 "e8469bbea199c3987b7e5027992437e4cc72a2566c3217d1783cbbf36cfd5b21"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.135.1/atlas-linux-x86_64.tar.gz"
      sha256 "1db1a5430055093af0f87520c40c8d83e62d6fad69e920effb1783846e6fa0b7"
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
