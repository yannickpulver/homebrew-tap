cask "copier" do
  version "2.0.24"
  sha256 "2141ad495b49a0ba91f8a714dc509497491765fa6fea71b6f82006a60c1b8dfd"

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
