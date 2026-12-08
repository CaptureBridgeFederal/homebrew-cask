cask "zestart" do
  version "1.0.12"
  sha256 "400445e4fe3f0d8290f8255027ebdebc9b4912f604d0d602c1045cc4eac01359"

  url "https://zestart.app/download/Zestart-#{version}.dmg"
  name "Zestart"
  desc "Taskbar, Start menu, Alt and Tab switcher and window snapping"
  homepage "https://zestart.app/"

  livecheck do
    url "https://zestart.app/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Zestart.app"

  uninstall quit: "com.zestartapp.zestart"

  zap trash: [
    "~/Library/Caches/com.zestartapp.zestart",
    "~/Library/HTTPStorages/com.zestartapp.zestart",
    "~/Library/Preferences/com.zestartapp.zestart.plist",
  ]
end
