cask "devkitty" do
  version "1.0.0,570"
  sha256 "b94dc2ec4a15723ea542f34dbb9a5caaf5120a8f560341842ab05cd7e1dedd10"

  url "https://github.com/egor-xyz/devkitty-releases/releases/download/v#{version.csv.first}-build#{version.csv.second}/DevKitty-#{version.csv.first}-#{version.csv.second}.zip"
  name "Devkitty"
  desc "Git, GitHub and worktree workspace with terminals and AI agents"
  homepage "https://devkitty.app/"

  livecheck do
    url "https://raw.githubusercontent.com/egor-xyz/devkitty-releases/main/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version},#{item.version}"
    end
  end

  auto_updates true
  depends_on macos: :golden_gate

  app "Devkitty.app"

  zap trash: [
    "~/Library/Application Scripts/app.devkitty.terminal",
    "~/Library/Application Support/app.devkitty.terminal",
    "~/Library/Application Support/Devkitty",
    "~/Library/Caches/app.devkitty.terminal",
    "~/Library/HTTPStorages/app.devkitty.terminal",
    "~/Library/HTTPStorages/app.devkitty.terminal.binarycookies",
    "~/Library/Logs/Devkitty",
    "~/Library/Preferences/app.devkitty.terminal.plist",
    "~/Library/Saved Application State/app.devkitty.terminal.savedState",
    "~/Library/WebKit/app.devkitty.terminal",
  ]
end
