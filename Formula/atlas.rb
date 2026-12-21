class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.172.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.172.0/atlas-darwin-aarch64.tar.gz"
      sha256 "245c1bfc6dc5bd4c0e69f621402164ea43751b1b323197af57890bda2e2454e9"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.172.0/atlas-darwin-x86_64.tar.gz"
      sha256 "ac0a3dbd7bf99a0bcbd92b481b3e88ce1dc6540d1597a3130ab7ee88b412d87c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.172.0/atlas-linux-aarch64.tar.gz"
      sha256 "9ccba2446a067963502fe33b5f723d4c53cff69db5052ac57a0eeac20eed3286"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.172.0/atlas-linux-x86_64.tar.gz"
      sha256 "ad85b671597d27165ca5ba8e293db3e865676b7bae668ea78911e2d2c8109949"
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
