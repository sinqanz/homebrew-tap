cask "macbuddy" do
  version "1.0"
  sha256 "94fe2b8871cda1424ef275281bcc01d569ddd3c38c17a2e6548ea785d217c3ac"

  url "https://github.com/sinqanz/macbuddy/releases/download/v#{version}/MacBuddy-macos.dmg"
  name "MacBuddy"
  desc "Pixel buddies that follow the pointer around the desktop"
  homepage "https://github.com/sinqanz/macbuddy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "MacBuddy.app"

  zap trash: "~/Library/Preferences/io.github.sinqanz.MacBuddy.plist"

  caveats <<~EOS
    MacBuddy isn't signed with a paid Apple developer certificate yet.
    The first time you open it, close the warning, then go to
    System Settings › Privacy & Security and click Open Anyway.
  EOS
end
