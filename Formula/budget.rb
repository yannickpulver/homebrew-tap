class Budget < Formula
  desc "Command-line client for the self-hosted budget app"
  homepage "https://github.com/yannickpulver/budget"
  version "0.3.10"
  license "MIT"

  on_macos do
    url "https://github.com/yannickpulver/budget/releases/download/v0.3.10/budget-0.3.10-darwin-arm64.tar.gz"
    sha256 "5d42e7dfd198c67056c5f2371acde903d695f7c73765e80989b7db03f52b65f0"

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/yannickpulver/budget/releases/download/v0.3.10/budget-0.3.10-linux-arm64.tar.gz"
      sha256 "50cacfe50c1e58a772c9c8c55b7b3fe077173f86463d593872678d2f9f0f9084"
    end
    on_intel do
      url "https://github.com/yannickpulver/budget/releases/download/v0.3.10/budget-0.3.10-linux-x64.tar.gz"
      sha256 "4cbde72ae55aab919c6d449ef07b903e4f8b074714023bcfcc3ee6f0218e5b4b"
    end
  end

  def install
    bin.install "budget"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/budget --version")
  end
end
