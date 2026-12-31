cask "anbo" do
  version "1.1.130"

  on_arm do
    sha256 "79e09ef2e7e56de3674e8d7c251ad40d88c77b1b7664022210f3cbf5691665d4"
    url "https://github.com/anbolink/releases/releases/download/v1.1.130/AnBo-macOS_1.1.130_arm64.dmg"
  end
  on_intel do
    sha256 "73a65c5c084abca026db67f2d590c224219ecda7b7f665cc632ec8204ab15c5c"
    url "https://github.com/anbolink/releases/releases/download/v1.1.130/AnBo-macOS_1.1.130_x64.dmg"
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
