cask "peek" do
  version "1.9.1,57"
  sha256 "8675685cd9d58c6529d52f3f6e58a441aa40c4ee172f9ca00ce164012aedcc25"

  url "https://downloads.peeknotch.com/Peek-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Peek"
  desc "Notch control surface for music, timers, meetings and files"
  homepage "https://peeknotch.com/"

  livecheck do
    url "https://downloads.peeknotch.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Peek.app"

  uninstall quit: "com.innovailabs.peek"

  # Left behind on purpose: the Files shelf
  # (~/Library/Application Support/com.innovailabs.peek/Shelf) can hold the
  # only copy of a dropped file, and ~/Library/Application Support/Peek/agents
  # is the relay ~/.claude/settings.json may still point at. The license and
  # trial live in the Keychain and on the server, so zap resets neither.
  zap trash: [
    "~/Library/Application Support/com.innovailabs.peek/com.crashlytics",
    "~/Library/Caches/com.crashlytics.data/com.innovailabs.peek",
    "~/Library/Caches/com.innovailabs.peek",
    "~/Library/HTTPStorages/com.innovailabs.peek",
    "~/Library/Preferences/com.innovailabs.peek.plist",
    "~/Library/Preferences/group.com.innovailabs.peek.firebase.plist",
  ]
end
