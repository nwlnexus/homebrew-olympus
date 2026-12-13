class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.136.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.136.0/atlas-darwin-aarch64.tar.gz"
      sha256 "88ba1010bff227f90fc9a2f216abfaeb9259085da534691e746c3f0d4d260eae"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.136.0/atlas-darwin-x86_64.tar.gz"
      sha256 "d6b24ded85ce274c148a503e16fe59047adaab5ebf0cbb568fc61d325a185c39"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.136.0/atlas-linux-aarch64.tar.gz"
      sha256 "268917647d99da071dbf535a10be754847a44a528b049b7dcacc9ab2f3c229dc"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.136.0/atlas-linux-x86_64.tar.gz"
      sha256 "91af7a1854905ba0ccac548afca40355102d60bbb7fada3b94f6ecc14747b9c7"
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
