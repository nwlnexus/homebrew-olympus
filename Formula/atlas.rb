class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.141.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.141.0/atlas-darwin-aarch64.tar.gz"
      sha256 "c70716e26e592a08fc5e37a7e1e451dc54e2498d9431555b3aa3130080ea5778"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.141.0/atlas-darwin-x86_64.tar.gz"
      sha256 "125ca1018806ec2177e3397fd31272cc0dc7c3e055a1a902765d699950bf6445"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.141.0/atlas-linux-aarch64.tar.gz"
      sha256 "72b6c9086d061b6d6ddad2cb5f4aa1b0b4cfc13d92ea7ea4ec9e41e562ba348c"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.141.0/atlas-linux-x86_64.tar.gz"
      sha256 "d10470ebcf16cb415b26028728e8bb2187ba9799b9e1e2c782e0384dbcac4c80"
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
