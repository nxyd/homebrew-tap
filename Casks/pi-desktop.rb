cask "pi-desktop" do
  version "0.25.1"

  on_arm do
    sha256 "572b7e4947e61fc2e5e46eefb55c8244d332afe4def4244f49971a540ca8d231"

    url "https://github.com/vastsa/PI-Desktop/releases/download/v#{version}/PI-Desktop-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "83a70d230e5df1e6eb22f23fae55a77bd50b61af61f9328a6628b52405cb85c2"

    url "https://github.com/vastsa/PI-Desktop/releases/download/v#{version}/PI-Desktop-#{version}-x64.dmg"
  end

  name "PI-Desktop"
  desc "Modular desktop workspace for AI agents"
  homepage "https://github.com/vastsa/PI-Desktop"

  livecheck do
    url "https://github.com/vastsa/PI-Desktop/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :monterey

  app "PI-Desktop.app"

  uninstall quit: "net.aiuo.pi-desktop"

  zap trash: [
    "~/.pi-desktop",
    "~/Library/Application Support/PI-Desktop",
    "~/Library/Caches/@pi-desktopdesktop-updater",
    "~/Library/Caches/net.aiuo.pi-desktop",
    "~/Library/HTTPStorages/net.aiuo.pi-desktop",
    "~/Library/Logs/PI-Desktop",
    "~/Library/Preferences/net.aiuo.pi-desktop.plist",
    "~/Library/Saved Application State/net.aiuo.pi-desktop.savedState",
  ]
end
