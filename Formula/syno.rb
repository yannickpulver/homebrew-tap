class Syno < Formula
  desc "Search files on a Synology NAS from the command line"
  homepage "https://github.com/yannickpulver/syno"
  url "https://github.com/yannickpulver/syno/releases/download/v0.1.0/syno-0.1.0-macos.tar.gz"
  sha256 "c440f042676319bb7b3e56058566c28700783f7da7b0b8ffba27f509b1ad7046"
  version "0.1.0"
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
