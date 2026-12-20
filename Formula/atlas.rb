class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.161.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.161.0/atlas-darwin-aarch64.tar.gz"
      sha256 "b0b28a10fcc4ad9ecc4e24c71ce0ffdc62457befe17de6b5fa2d9328830c74ae"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.161.0/atlas-darwin-x86_64.tar.gz"
      sha256 "465b3267bc0728fd46c0a7f7f3948e8930710d42b6347a146eaa9b3ea6626ee4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.161.0/atlas-linux-aarch64.tar.gz"
      sha256 "8d89b070dcccd393b4524d9a68458d9654e86480189b968c6a03f3cb2942b593"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.161.0/atlas-linux-x86_64.tar.gz"
      sha256 "f15f5e29c3793f4fcac487005e09bf06db90d808935dbc0d31b750081076b439"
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
