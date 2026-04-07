# This file is a template — placeholders are substituted by the release workflow.
# The rendered version lives in https://github.com/berg/homebrew-ptl
class Ptl < Formula
  desc "Brother P-Touch label printer CLI"
  homepage "https://github.com/berg/ptl"
  version "0.1.0"
  license "GPL-3.0"

  on_macos do
    on_intel do
      url "https://github.com/berg/ptl/releases/download/v0.1.0/ptl-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ab9fd02a0ac0857d8a9d4b03dd1713038a4361ea5e2308d85c20503302e6a4bc"
    end
    on_arm do
      url "https://github.com/berg/ptl/releases/download/v0.1.0/ptl-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "963c66c14e1a6343f1af087433dedcb5d65a78c41b3eaaf82e2a3d3837331a2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/berg/ptl/releases/download/v0.1.0/ptl-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9d265795593c2189366ca6673102ac7d79974239ff82e8d548c422ed7cd7abb2"
    end
    on_arm do
      url "https://github.com/berg/ptl/releases/download/v0.1.0/ptl-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5a348e3a756aaf8cc17a0c0651f4ee498d92c7a6af69560a662391d2d6d552d2"
    end
  end

  depends_on "libusb"

  def install
    bin.install "ptl"
  end

  test do
    assert_match "ptl", shell_output("#{bin}/ptl --help 2>&1")
  end
end
