cask "coop-app" do
  version "20.0.1"
  sha256 "1add95e99686e5d7ccdc9562b0b0719aa37d9ee7dfc7b4a849c30cae891f8530"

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
