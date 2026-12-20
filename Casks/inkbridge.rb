cask "inkbridge" do
  version "1.3.1"
  sha256 "54a77097b032de21a35f856530ab120b7713c6c2047962f217e2b2b7de323a1d"

  url "https://dl.xxmstudio.com/inkbridge/macos/InkBridge-#{version}.dmg"
  name "InkBridge"
  desc "Use an iPad and Apple Pencil as a graphics tablet"
  homepage "https://inkbridge.pages.dev/"

  livecheck do
    url "https://github.com/xxm-studio/homebrew-inkbridge"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "InkBridge.app"

  zap trash: "~/Library/Preferences/com.inkbridge.mac.plist"
end
