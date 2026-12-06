cask "leo-app" do
  version "0.40.11"
  sha256 "6f40ddf776368fc17e6c3d7806d44934581ea6ad18a6a49535bb4469dd2117bd"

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
