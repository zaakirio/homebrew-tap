cask "anacrux" do
  version "0.2.0"
  sha256 "SHA256_OF_DMG" # replaced per release: shasum -a 256 dist/Anacrux-<version>.dmg

  url "https://github.com/zaakirio/Anacrux/releases/download/v#{version}/Anacrux-#{version}.dmg"
  name "Anacrux"
  desc "Mission control for your coding agents"
  homepage "https://github.com/zaakirio/Anacrux"

  depends_on macos: ">= :sonoma"

  app "Anacrux.app"

  zap trash: [
    "~/Library/Application Support/Anacrux",
    "~/Library/Preferences/com.anacrux.app.plist",
    "~/Library/Saved Application State/com.anacrux.app.savedState",
  ]
end
