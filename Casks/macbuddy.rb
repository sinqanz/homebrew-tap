cask "macbuddy" do
  version "1.1"
  sha256 "f4239af2dbc7eb95bd2e6d18880971dea24bf34e9011a370bb4bc5c62750b08b"

  url "https://github.com/sinqanz/macbuddy/releases/download/v#{version}/MacBuddy-macos.dmg"
  name "MacBuddy"
  desc "Pixel buddies that follow the pointer around the desktop"
  homepage "https://github.com/sinqanz/macbuddy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "MacBuddy.app"

  zap trash: "~/Library/Preferences/io.github.sinqanz.MacBuddy.plist"

  caveats <<~EOS
    MacBuddy isn't signed with a paid Apple developer certificate yet.
    The first time you open it, close the warning, then go to
    System Settings › Privacy & Security and click Open Anyway.
  EOS
end
