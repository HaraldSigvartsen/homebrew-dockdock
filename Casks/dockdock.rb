cask "dockdock" do
  version "3.1"
  sha256 "925480338845245e0b62eb143218e9223f8d79848cfecc96d54416a41ffe6b82"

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
