cask "statecraft" do
  arch arm: "arm64", intel: "x64"

  version "3.6.0"
  sha256 arm:   "d17a0a05f49e5126db73291c5b55ac168111c11ef4de7f3489b22bd69c89f9f4",
         intel: "bcff352fd3cbcf6df28d0866a7fcc07819ce05525b219bd82430ec8e26f3fdf7"

  url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/Statecraft-macos-#{arch}.dmg"
  name "Statecraft"
  desc "Local-first canvas for designing and reviewing real React and Vue user flows"
  homepage "https://statecraftapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"
  conflicts_with formula: "statecraft"

  app "Statecraft.app"
  binary "#{appdir}/Statecraft.app/Contents/Resources/statecraft"

  uninstall quit: "app.statecraft.sync"

  # Intentionally omits ~/.statecraft (which stores local SQLite databases,
  # uploaded assets, and CLI auth/settings) and ~/Statecraft (synced projects).
  zap trash: [
    "~/Library/Caches/app.statecraft.sync",
    "~/Library/Logs/Statecraft",
    "~/Library/Preferences/app.statecraft.sync.plist",
    "~/Library/Saved Application State/app.statecraft.sync.savedState",
    "~/Library/WebKit/app.statecraft.sync",
  ]
end
