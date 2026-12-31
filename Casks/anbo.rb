cask "anbo" do
  version "1.1.131"

  on_arm do
    sha256 "1f0f7cd9a9573eaa222889d732dd05bbeb7dbdaf2a246ef464ac66378694042d"
    url "https://github.com/anbolink/releases/releases/download/v1.1.131/AnBo-macOS_1.1.131_arm64.dmg"
  end
  on_intel do
    sha256 "12f033166374784ce96a11f5461916355695c71483c7744ece89261f098e41e7"
    url "https://github.com/anbolink/releases/releases/download/v1.1.131/AnBo-macOS_1.1.131_x64.dmg"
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
