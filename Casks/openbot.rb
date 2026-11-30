cask "openbot" do
  arch arm: "arm64", intel: "x64"

  version "0.81.2"
  sha256 arm:   "0a7c80b294f46a7b2030a721f8428acbc93a6d735981002ae1f6328953bdef97",
         intel: "ff9afb21dfe4d9f3d4394da6911553d6a8a19ce6e3c28030708d35ae90ee425b"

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
    "~/Library/Caches/cua-driver",
    "~/Library/Caches/openbot-updater",
    "~/Library/Preferences/app.openbot.desktop.plist",
  ]
end
