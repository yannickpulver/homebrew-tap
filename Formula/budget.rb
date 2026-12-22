class Budget < Formula
  desc "Command-line client for the self-hosted budget app"
  homepage "https://github.com/yannickpulver/budget"
  version "0.3.9"
  license "MIT"

  on_macos do
    url "https://github.com/yannickpulver/budget/releases/download/v0.3.9/budget-0.3.9-darwin-arm64.tar.gz"
    sha256 "224421a88a26eb3dab33f7301b88e3e194f6bf7a5a1ee50a9b962163b0a31698"

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/yannickpulver/budget/releases/download/v0.3.9/budget-0.3.9-linux-arm64.tar.gz"
      sha256 "fabcdb6e38a6d91c136e86304b68847c7877cc4f581c0242465aea099da8e2f8"
    end
    on_intel do
      url "https://github.com/yannickpulver/budget/releases/download/v0.3.9/budget-0.3.9-linux-x64.tar.gz"
      sha256 "9b5e6e4927d05b36cf3b9bf068ac97e43fca308d2b8d9c3e366e6400d0f85ca0"
    end
  end

  def install
    bin.install "budget"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/budget --version")
  end
end
