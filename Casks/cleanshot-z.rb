cask "cleanshot-z" do
  version "0.2.0"
  sha256 "e7d78357d4b64272d30248d6b5145bc4ebbe18794297ce8f278a7275310ba253"

  url "https://github.com/esafirm/cleanshot-z/releases/download/v#{version}/Cleanshot-Z-#{version}.dmg"
  name "Cleanshot Z"
  desc "Menu bar app for screenshots and screen recordings"
  homepage "https://github.com/esafirm/cleanshot-z"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

  app "Cleanshot Z.app"

  # The app is signed with a self-signed certificate, so Gatekeeper would block the first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Cleanshot Z.app"]
  end

  uninstall quit: "com.nolambda.cleanshotz"

  zap trash: [
    "~/Library/Application Support/Cleanshot Z",
    "~/Library/Caches/com.nolambda.cleanshotz",
    "~/Library/HTTPStorages/com.nolambda.cleanshotz",
    "~/Library/HTTPStorages/com.nolambda.cleanshotz.binarycookies",
    "~/Library/Preferences/com.nolambda.cleanshotz.plist",
  ]
end
