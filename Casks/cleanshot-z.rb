cask "cleanshot-z" do
  version "0.3.0"
  sha256 "fe2b54b9e230c2858f7328a99c375eb6aa9ff725b2f4f680865d61dbd192dc54"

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
