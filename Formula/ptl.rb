# This file is a template — placeholders are substituted by the release workflow.
# The rendered version lives in https://github.com/berg/homebrew-ptl
class Ptl < Formula
  desc "Brother P-Touch label printer CLI"
  homepage "https://github.com/berg/ptl"
  version "0.2.0"
  license "GPL-3.0"

  on_macos do
    on_intel do
      url "https://github.com/berg/ptl/releases/download/v0.2.0/ptl-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "a632be6582d41b472aa3b0733051d68b074b5ac941bcd57db251c3f5dce79392"
    end
    on_arm do
      url "https://github.com/berg/ptl/releases/download/v0.2.0/ptl-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "ca35f4e330e4cae295027c3890a56cfb19273789467721c86ca71ed9a9d75f73"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/berg/ptl/releases/download/v0.2.0/ptl-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c04eb272d89657481520129c3cf12a230c44aa51fa9d65fef402c598657e8f42"
    end
    on_arm do
      url "https://github.com/berg/ptl/releases/download/v0.2.0/ptl-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c7b3061793ce86b16fe6f3f3e216ef56cc2b1d7fb467d5f876feebf0d7f2adab"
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
