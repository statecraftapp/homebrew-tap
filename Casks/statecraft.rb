cask "statecraft" do
  version "3.5.0"
  sha256 "af9856dfb8e9a5ad328438f081828b858921a06bf16ca1e5838d9e695429eda9"

  url "https://github.com/statecraftapp/statecraft/releases/download/v#{version}/Statecraft-macos-arm64.dmg"
  name "Statecraft"
  desc "Local-first canvas for designing and reviewing real React and Vue user flows"
  homepage "https://statecraftapp.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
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
