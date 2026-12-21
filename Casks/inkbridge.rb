cask "inkbridge" do
  version "1.3.2"
  sha256 "2285de62b45c42f0a6dd4fbf5672548933349fa4596cf25a99a871ba921e3346"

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
