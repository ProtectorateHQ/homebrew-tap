cask "co-op" do
  version "17.0.0"
  sha256 "f02cdd6236ba6deb7b7ac36ca12cda63126c95d803f4becec17785d982fe46df"

  url "https://github.com/AndrewDryga/coop/releases/download/v#{version}/co-op-v#{version}-macos-arm64.dmg",
      verified: "github.com/AndrewDryga/coop/"
  name "co:op"
  desc "Run coding agents in parallel, each in its own sandbox"
  homepage "https://coop.dryga.com/"

  # The app updates itself through its signed feed.
  auto_updates true
  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "co-op.app"
  # The app carries its own coop. This links it for a terminal, as the app's own
  # "Install Command-Line Tool" does.
  binary "#{appdir}/co-op.app/Contents/MacOS/coop"

  zap trash: "~/.local/state/coop-gui"
end
