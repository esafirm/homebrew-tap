cask "cleanshot-z" do
  version "0.4.0"
  sha256 "253d1cde2f9c7bb7bb945348f8ef94e148d19a7e0142ae1ad88281bf5b3648e3"

  url "https://github.com/esafirm/cleanshot-z/releases/download/v#{version}/Cleanshot-Z-#{version}.dmg"
  name "Cleanshot Z"
  desc "Menu bar app for screenshots and screen recordings"
  homepage "https://github.com/esafirm/cleanshot-z"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "Cleanshot Z.app"

  uninstall quit: "com.nolambda.cleanshotz"

  zap trash: [
    "~/Library/Application Support/Cleanshot Z",
    "~/Library/Caches/com.nolambda.cleanshotz",
    "~/Library/HTTPStorages/com.nolambda.cleanshotz",
    "~/Library/HTTPStorages/com.nolambda.cleanshotz.binarycookies",
    "~/Library/Preferences/com.nolambda.cleanshotz.plist",
  ]

  caveats <<~EOS
    Cleanshot Z is signed with a self-signed certificate, so macOS blocks the first launch.
    Open it once, then click Open Anyway in System Settings > Privacy & Security.
  EOS
end
