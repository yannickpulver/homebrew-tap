class Syno < Formula
  desc "Search files on a Synology NAS from the command line"
  homepage "https://github.com/yannickpulver/syno"
  url "https://github.com/yannickpulver/syno/releases/download/v0.3.0/syno-0.3.0-macos.tar.gz"
  sha256 "f6c279d0ed2b29c27dcae328a5e5730fcba8afab079612080d6fdfcccf86b9b9"
  version "0.3.0"
  license "MIT"

  depends_on :macos

  def install
    bin.install "syno"
  end

  def caveats
    "Run `syno setup` to connect to your NAS."
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/syno --version")
  end
end
