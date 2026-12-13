cask "notch-island" do
  version "2.1"
  sha256 "3a11b4730ce233b7cd5cf7d709581f7b93aef818ff0cd49890ba3f001818859a"

  url "https://github.com/sinqanz/notch-island/releases/download/v#{version}/NotchIsland-macos.dmg"
  name "Notch Island"
  desc "Notch-style music player that springs open at the top of the screen"
  homepage "https://github.com/sinqanz/notch-island"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Notch Island.app"

  zap trash: "~/Library/Preferences/io.github.sinqanz.NotchIsland.plist"

  caveats <<~EOS
    Notch Island isn't signed with a paid Apple developer certificate yet.
    The first time you open it, close the warning, then go to
    System Settings › Privacy & Security and click Open Anyway.
  EOS
end
