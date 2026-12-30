cask "widgethub" do
  version "1.0"
  sha256 "756655310e4d069c324eae924ed143b13be12e869a821cd3ef4e0686d9c1d400"

  url "https://github.com/Hitjack007/widgetHub/releases/download/v1.0/widgetHub-1.0.dmg"
  name "widgetHub"
  desc "Compact desktop widget tiles that run your shortcuts in the background"
  homepage "https://github.com/Hitjack007/widgetHub"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "widgetHub.app"

  # Clears the quarantine flag so macOS doesn't show its security warning on first open.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/widgetHub.app"]
  end

  uninstall quit: "com.marksstuff.widgetHub"

  zap trash: [
    "~/Library/Containers/com.marksstuff.widgetHub.ShortcutShelf",
    "~/Library/Group Containers/FKAWU8PYZU.com.marksstuff.widgetHub",
    "~/Library/Preferences/com.marksstuff.widgetHub.plist",
  ]
end
