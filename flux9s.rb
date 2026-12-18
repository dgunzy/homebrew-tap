class Flux9s < Formula
  desc "K9s-inspired terminal UI for monitoring Flux GitOps resources"
  homepage "https://github.com/dgunzy/flux9s"
  version "1.5.7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.7/flux9s-macos-x86_64.tar.gz"
      sha256 "605f131c096c3f499496b216eeff858c8d23d18927955f490b6e70cfd59f0e70"
    elsif Hardware::CPU.arm?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.7/flux9s-macos-aarch64.tar.gz"
      sha256 "9765d0a03f7c596f7a77cbeaa45751aeecf970b1709d8a78c2f4f0a69818f622"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.7/flux9s-linux-x86_64-musl.tar.gz"
      sha256 "4af4ceeac3e28344d70330b7da9758ba7b164745ee7c6810fa39b09e29624b49"
    end
  end

  def install
    bin.install "flux9s"
  end

  test do
    system "#{bin}/flux9s", "version"
  end
end
