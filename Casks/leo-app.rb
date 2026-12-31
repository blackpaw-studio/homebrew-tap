cask "leo-app" do
  version "0.41.16"
  sha256 "6d28329621825507530ed7b9eacd31bff21556b9ef8bd0ee98cf045c9b272a29"

  url "https://github.com/blackpaw-studio/leo-app/releases/download/leo-v#{version}/Leo.dmg"
  name "Leo"
  desc "Supervisor for persistent Claude Code agents"
  homepage "https://leo.blackpaw.studio/"

  livecheck do
    url :url
    regex(/^leo-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Leo.app"

  zap trash: [
    "~/.leo/app",
    "~/Library/Application Support/studio.blackpaw.leo.macos",
    "~/Library/Caches/studio.blackpaw.leo.macos",
    "~/Library/HTTPStorages/studio.blackpaw.leo.macos",
    "~/Library/Preferences/studio.blackpaw.leo.macos.plist",
    "~/Library/Saved Application State/studio.blackpaw.leo.macos.savedState",
  ]
end
