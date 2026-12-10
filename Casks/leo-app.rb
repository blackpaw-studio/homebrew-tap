cask "leo-app" do
  version "0.41.0"
  sha256 "645b9a9bd76710715b5c1ffc922125ab9546b8556e63a2abe9f828e05da48e05"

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
