cask "leo-app" do
  version "0.40.8"
  sha256 "da1f7c7e0d490113be48cea18a363d15e3893a4f751f1419ba9524599f0a48b8"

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
