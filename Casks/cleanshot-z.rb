cask "cleanshot-z" do
  version "0.5.0"
  sha256 "45276ce856deb66cb8782f27f77d98d583a4fc6ef6b62b2ba1119dc5e4f07453"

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
