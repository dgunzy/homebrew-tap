class Flux9s < Formula
  desc "K9s-inspired terminal UI for monitoring Flux GitOps resources"
  homepage "https://github.com/dgunzy/flux9s"
  version "1.5.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.6/flux9s-macos-x86_64.tar.gz"
      sha256 "863e86e6222928876690e17ab965416ff6bafad669b6cfcde2d039eabf0cbf4f"
    elsif Hardware::CPU.arm?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.6/flux9s-macos-aarch64.tar.gz"
      sha256 "98989d418c6ab8336be8ef698ce36acf91637c8c6478d6e0a3fa99a54a149c80"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dgunzy/flux9s/releases/download/v1.5.6/flux9s-linux-x86_64-musl.tar.gz"
      sha256 "8b469803efe2a78352e386015a14d3d60c43b539194b4bdcac9152da9981f689"
    end
  end

  def install
    bin.install "flux9s"
  end

  test do
    system "#{bin}/flux9s", "version"
  end
end
