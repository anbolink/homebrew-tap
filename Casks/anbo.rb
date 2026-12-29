cask "anbo" do
  version "1.1.122"

  on_arm do
    sha256 "eeca33982661848470bb12ffafd782fd41e50231abaa614dff20b335147c7c31"
    url "https://github.com/anbolink/releases/releases/download/v#{version}/AnBo-macOS_#{version}_arm64.dmg"
  end
  on_intel do
    sha256 "b97163cdef44884473021c81fa43070a0f75a70332254e7776c19edab48ae0c7"
    url "https://github.com/anbolink/releases/releases/download/v#{version}/AnBo-macOS_#{version}_x64.dmg"
  end

  name "AnBo"
  desc "Global VPN client with dedicated residential & ISP IPs, smart routing, and HTTP/SOCKS5 proxy"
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
