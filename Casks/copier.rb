cask "copier" do
  version "2.0.29"
  sha256 "0181369204860aa59596719de7225d8fb02e4b96e68f30f79ae029e464c3b039"

  url "https://github.com/yannickpulver/copier/releases/download/v#{version}/Copier-#{version}.zip"
  name "copier"
  desc "Back up photos and videos from SD cards to NAS or SSD"
  homepage "https://github.com/yannickpulver/copier"

  # Sparkle updates the app in place, so brew shouldn't try to as well.
  auto_updates true
  depends_on macos: ">= :tahoe"

  app "Copier.app"
  # The app's own binary is also the command line tool.
  binary "#{appdir}/Copier.app/Contents/MacOS/Copier", target: "copier"

  zap trash: [
    "~/Library/Preferences/com.yannickpulver.copier.plist",
    "~/Library/Application Support/copier",
    "~/Library/Saved Application State/com.yannickpulver.copier.savedState",
  ]
end
