cask "notch-island" do
  version "4.0"
  sha256 "d89280b593f40d7aadca36d5dc9a525b2eaa799c4317ec4266972bca3d919759"

  url "https://github.com/sinqanz/notch-island/releases/download/v#{version}/NotchIsland-macos.dmg"
  name "Notch Island"
  desc "Notch with live activities, a timer and a music player at the top of the screen"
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
