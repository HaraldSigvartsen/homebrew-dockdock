cask "dockdock" do
  version "2.0"
  sha256 "74e075b6645fc452dcf84d19cb1edcb09ee5ae3a920d351b228ab41c63e834d0"

  url "https://github.com/HaraldSigvartsen/DockDock/releases/download/v#{version}/DockDock-#{version}.zip"
  name "DockDock"
  desc "Dock replacement with several docks, widgets and themes"
  homepage "https://github.com/HaraldSigvartsen/DockDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "DockDock.app"

  # DockDock isn't notarized by Apple, so macOS would refuse to open the downloaded app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/DockDock.app"]
  end

  # Quitting normally lets DockDock give the macOS Dock back.
  uninstall quit: "app.dockdock.mac"

  zap trash: [
    "~/Library/Application Support/DockDock",
    "~/Library/Caches/app.dockdock.mac",
    "~/Library/Preferences/app.dockdock.mac.plist",
  ]
end
