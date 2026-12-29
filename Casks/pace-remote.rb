# Written by packaging/channels/homebrew.sh in Pace Remote's repository, on
# each stable release: change that script, not this file.
cask "pace-remote" do
  version "0.2.0"
  sha256 "31581aeadbe6ac631d05573bb35955b96cd6f4d1239ae5d7f9f68a7d8298c237"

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
