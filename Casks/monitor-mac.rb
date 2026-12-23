cask "monitor-mac" do
  version "1.3"
  sha256 "55ce51803816ee4cdd03428d81e9000f9d514432ccaf5f499e35f9994d8cac8e"

  url "https://github.com/Jonathanlight/monitor_mac/releases/download/v#{version}/Monitor-Mac-#{version}.dmg"
  name "Monitor Mac"
  desc "Shows what slows the computer down, frees up space and removes apps cleanly"
  homepage "https://github.com/Jonathanlight/monitor_mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Monitor Mac.app"

  zap trash: [
    "~/Library/Caches/local.monitormac",
    "~/Library/HTTPStorages/local.monitormac",
    "~/Library/Preferences/local.monitormac.plist",
    "~/Library/Saved Application State/local.monitormac.savedState",
  ]
end
