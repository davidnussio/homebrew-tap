cask "divano" do
  version "0.1.0"
  sha256 "3a1e167211dd4a0ad6aeea0d1343d64b9bdac37144eaebeefdc09a13c89ee9de"

  url "https://github.com/davidnussio/divano-desktop-releases/releases/download/v#{version}/Divano-#{version}-macOS-arm64.dmg"
  name "Divano"
  desc "IPTV player with downloads, for your own playlists"
  homepage "https://divano.dambox.ch/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  # signed with Developer ID and notarized: Gatekeeper opens it without extra steps
  app "Divano.app"

  # downloaded videos (~/Movies/Divano) stay
  zap trash: [
    "~/Library/Application Support/ch.dambox.divano.desktop",
    "~/Library/Caches/ch.dambox.divano.desktop",
    "~/Library/HTTPStorages/ch.dambox.divano.desktop",
    "~/Library/Preferences/ch.dambox.divano.desktop.plist",
    "~/Library/Saved Application State/ch.dambox.divano.desktop.savedState",
  ]
end
