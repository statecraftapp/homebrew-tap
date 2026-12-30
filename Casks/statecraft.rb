cask "statecraft" do
  arch arm: "arm64", intel: "x64"

  version "3.6.1"
  sha256 arm:   "65a62f727d64eaad2b9fbd0ea1eac365bd15a29ae449810f3cba964187500a89",
         intel: "c15acc9a2f2b8da2263907ccc99ea4d98eb59e6e8d7c6a7e4e6db778e62d0e07"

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
