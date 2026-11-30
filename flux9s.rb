class Flux9s < Formula
  desc "K9s-inspired terminal UI for monitoring Flux GitOps resources"
  homepage "https://github.com/dgunzy/flux9s"
  version "1.5.5"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.5/flux9s-macos-x86_64.tar.gz"
      sha256 "3b9ff14f1a5ef378bc5cd5dd8e35b67bc3b811bf7b5f5576bcf11f97ae1fcd6b"
    elsif Hardware::CPU.arm?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.5/flux9s-macos-aarch64.tar.gz"
      sha256 "b2a77f93cacde70ddb8b8acdda844c49d38b60c0c005100a79f319c8550414e7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.5/flux9s-linux-x86_64-musl.tar.gz"
      sha256 "5737d145cd9727b3fd070c46c2ce73b841f89aef9899148c3532366248602961"
    end
  end

  def install
    bin.install "flux9s"
  end

  test do
    system "#{bin}/flux9s", "version"
  end
end
