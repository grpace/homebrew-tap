# Written by packaging/channels/homebrew.sh in Pace Remote's repository, on
# each stable release: change that script, not this file.
cask "pace-remote" do
  version "0.1.6"
  sha256 "6e05ee13dbf9472cbbbb984aa5640406b78518547cfb9e3ade1cf843eb6df9bb"

  url "https://github.com/grpace/pace-remote/releases/download/v#{version}/pace-remote-#{version}-macos-arm64.dmg"
  name "Pace Remote"
  desc "Open your own computers from any of your devices"
  homepage "https://github.com/grpace/pace-remote"

  # The app updates itself (Settings, About), from the same signed releases.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Pace Remote.app"
  binary "#{appdir}/Pace Remote.app/Contents/MacOS/pace"

  zap trash: [
    "~/Library/Application Support/pace-remote",
    "~/Library/LaunchAgents/pace-host.plist",
  ]
end
