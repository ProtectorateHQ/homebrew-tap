cask "coop-app" do
  version "20.1.0"
  sha256 "fc6341066cb94484f1dd303629e8e73ef8f80e86de347db87da7ad752fc155e4"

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
