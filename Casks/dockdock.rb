cask "dockdock" do
  version "2.2"
  sha256 "34ee47f5f1e31578fef7ff9c003415bc371a9ac9fe4553f3f157dfb0d7d9bf49"

  url "https://github.com/HaraldSigvartsen/DockDock/releases/download/v#{version}/DockDock-#{version}.zip"
  name "DockDock"
  desc "Dock replacement with several docks, widgets and themes"
  homepage "https://github.com/HaraldSigvartsen/DockDock"

  livecheck do
    url :url
    strategy :github_latest
  end

  # DockDock updates itself (Check for Updates…), so brew upgrade leaves it alone.
  auto_updates true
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
