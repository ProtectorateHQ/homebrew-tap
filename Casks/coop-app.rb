cask "coop-app" do
  version "17.1.0"
  sha256 "9b4f24155862ffab91414ebe0d4c0c317f8e32636a3d025f7daa3c9eaa90cee3"

  url "https://github.com/AndrewDryga/coop/releases/download/v#{version}/co-op-v#{version}-macos-arm64.dmg"
  name "co:op"
  desc "Run coding agents in parallel, each in its own sandbox"
  homepage "https://coop.dryga.com/"

  # The app updates itself through its signed feed.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "co-op.app"
  # The app carries its own coop. This links it for a terminal, as the app's own
  # "Install Command-Line Tool" does.
  binary "#{appdir}/co-op.app/Contents/MacOS/coop"

  zap trash: "~/.local/state/coop-gui"
end
