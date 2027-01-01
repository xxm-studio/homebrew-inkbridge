cask "inkbridge" do
  version "1.4.0"
  sha256 "a5b07434da2b687713eabed334af9c4dadcef2632f62ed03f6bef8f3a1250ff5"

  url "https://dl.xxmstudio.com/inkbridge/macos/InkBridge-#{version}.dmg"
  name "InkBridge"
  desc "Turn your iPad or iPhone into a drawing tablet, trackpad, and laser remote"
  homepage "https://xxmstudio.com/inkbridge/"

  livecheck do
    url "https://github.com/xxm-studio/homebrew-inkbridge"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "InkBridge.app"

  zap trash: "~/Library/Preferences/com.inkbridge.mac.plist"
end
