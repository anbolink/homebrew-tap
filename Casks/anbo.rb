cask "anbo" do
  version "1.1.126"

  on_arm do
    sha256 "11f10850b111c403bcf3d333629a2588ab659da009bda8e9e800e86e4f192e7f"
    url "https://github.com/anbolink/releases/releases/download/v1.1.126/AnBo-macOS_1.1.126_arm64.dmg"
  end
  on_intel do
    sha256 "4f1e97eab60d814425446b154ae0d189f3e6b1f2be3109ce492da4b76c5fd37d"
    url "https://github.com/anbolink/releases/releases/download/v1.1.126/AnBo-macOS_1.1.126_x64.dmg"
  end

  name "AnBo"
  desc "Desktop client for AnboVPN with encrypted tunneling, dedicated residential IPs, and proxy access"
  homepage "https://www.anbolink.com"

  livecheck do
    url "https://github.com/anbolink/releases/releases/latest"
    strategy :github_latest
  end

  app "AnBo.app"

  zap trash: [
    "~/Library/Application Support/AnBo",
    "~/Library/Preferences/com.anbo.client.plist",
    "~/Library/Saved Application State/com.anbo.client.savedState",
  ]
end
