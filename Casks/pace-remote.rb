# Written by packaging/channels/homebrew.sh in Pace Remote's repository, on
# each stable release: change that script, not this file.
cask "pace-remote" do
  version "0.1.9"
  sha256 "10709b485c8a3bd5e6a74d505bc74129f6d2c371710e492a31d9d24cf62fe121"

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
