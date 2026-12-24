cask "klipboard" do
  version "0.6.0"
  sha256 "82e7ff8b7d310f2e656e517d9b8f875ff880da47c3395e8ae8bb6cde96e5d017"

  url "https://github.com/akai-49/Klipboard/releases/download/v#{version}/Klipboard-#{version}.dmg"
  name "Klipboard"
  desc "Clipboard history, snippets and paste stack for the menu bar"
  homepage "https://github.com/akai-49/Klipboard"

  auto_updates true
  depends_on macos: :sonoma

  app "Klipboard.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Klipboard.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Klipboard",
    "~/Library/Preferences/com.abhishek.Klipboard.plist",
  ]
end
