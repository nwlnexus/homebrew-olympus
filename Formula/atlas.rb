class Atlas < Formula
  desc "Operator CLI/TUI for the Olympus homelab"
  homepage "https://github.com/nwlnexus/olympus-sdk"
  version "0.131.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.2/atlas-darwin-aarch64.tar.gz"
      sha256 "0560bd3fa0cfeeed894e274be522e87a1a918ea4da4c056134cfb30de7db0e2a"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.2/atlas-darwin-x86_64.tar.gz"
      sha256 "31d48733022a5cd07d470416f0d431f220c72afbd6afeabaf44109c440448313"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.2/atlas-linux-aarch64.tar.gz"
      sha256 "8344ca389146408f1231c093d15f14e49bc45c85b4ebae83ffefc2fd4779d4f1"
    else
      url "https://dl.nwlnexus.io/releases/atlas/atlas-v0.131.2/atlas-linux-x86_64.tar.gz"
      sha256 "641c0d881bbedf60c27d21b150c16df69d1adb97ef3d5b1fe63604caaefb48f6"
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
