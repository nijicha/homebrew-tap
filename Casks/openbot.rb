cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.81.1"
  sha256 arm:   "24cb7161c54d9396b54a0085a449cb5713eb6211474a9ce4b01d3995eaf1b345",
         intel: "f23548f158966fe6e4a1b30829e3db00b02d2beb11f0aa53d915a6a4ec9c4f77"

  url "https://github.com/nightly-labs/openbot/releases/download/v#{version}/OpenBot-#{version}-#{arch}.dmg"
  name "OpenBot"
  desc "Team of AI agents that runs on your existing AI plans"
  homepage "https://openbot.run/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "OpenBot.app"

  zap trash: [
    "~/Library/Application Support/OpenBot",
    "~/Library/Caches/app.openbot.desktop",
    "~/Library/Caches/app.openbot.desktop.ShipIt",
    "~/Library/Logs/OpenBot",
    "~/Library/Preferences/app.openbot.desktop.plist",
    "~/Library/Saved Application State/app.openbot.desktop.savedState",
  ]
end
