cask "anbo" do
  version "1.1.132"

  on_arm do
    sha256 "84a5729a86f2ec2ac123b8469b70974c179a6eb0fdf6201e75b3081bb298e7e5"
    url "https://github.com/anbolink/releases/releases/download/v1.1.132/AnBo-macOS_1.1.132_arm64.dmg"
  end
  on_intel do
    sha256 "400c55a3dae251ec3e2ea94942f73b3d096320e0f81ad9523537e69d7c043a97"
    url "https://github.com/anbolink/releases/releases/download/v1.1.132/AnBo-macOS_1.1.132_x64.dmg"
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
