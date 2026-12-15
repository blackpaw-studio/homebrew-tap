cask "leo-app" do
  version "0.41.4"
  sha256 "6c0ac0df3c3e47d5708468f70242bd851fdc9bfdb3cd4f0c7aa14b5e741575da"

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
