cask "anacrux" do
  version "0.2.0"
  sha256 "b60e4997d3cf10084154b000bb59bff392232146e13aa70289833a1f16dfb1c6" # shasum -a 256 dist/Anacrux-<version>.dmg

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
