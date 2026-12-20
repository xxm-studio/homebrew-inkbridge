cask "inkbridge" do
  version "1.3.0"
  sha256 "fc8f7d92c63724722a010179c2d9aa44b1885f1ecb1105e8de3aa354048744ad"

  url "https://dl.xxmstudio.com/inkbridge/macos/InkBridge-#{version}.dmg"
  name "InkBridge"
  desc "Use an iPad and Apple Pencil as a graphics tablet"
  homepage "https://inkbridge.pages.dev/"

  livecheck do
    url "https://github.com/xxm-studio/homebrew-inkbridge"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "InkBridge.app"

  zap trash: "~/Library/Preferences/com.inkbridge.mac.plist"
end
