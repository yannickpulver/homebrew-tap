class Syno < Formula
  desc "Search files on a Synology NAS from the command line"
  homepage "https://github.com/yannickpulver/syno"
  url "https://github.com/yannickpulver/syno/releases/download/v0.2.0/syno-0.2.0-macos.tar.gz"
  sha256 "9496cb09b0105aa0ed8f9d94351f58e2b6d6ba88080897cbc861c82ec8092873"
  version "0.2.0"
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
