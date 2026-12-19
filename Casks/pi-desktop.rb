cask "pi-desktop" do
  version "0.25.0"

  on_arm do
    sha256 "39e01583d1def124a8feb5a30282021d33d720264ea0d93f535d21641361dc6d"

    url "https://github.com/vastsa/PI-Desktop/releases/download/v#{version}/PI-Desktop-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "139bba5413afdb5684ca29ef5ad9f2450766e68c98403e8d6d7fc2cd7ffd8e68"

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
