cask "sheaf" do
  version "1.0.0"
  sha256 "2352d3048a308e7297ee62dc87af97ef109ff4c5e6564dfcb8688944ee53cb3d"

  url "https://github.com/sinqanz/sheaf/releases/download/v#{version}/Sheaf-macOS.dmg"
  name "Sheaf"
  desc "Merge, split, organize, sign and convert PDFs without uploading them"
  homepage "https://github.com/sinqanz/sheaf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :catalina"

  app "Sheaf.app"

  zap trash: [
    "~/Library/Application Support/io.github.sinqanz.sheaf",
    "~/Library/Caches/io.github.sinqanz.sheaf",
    "~/Library/Saved Application State/io.github.sinqanz.sheaf.savedState",
    "~/Library/WebKit/io.github.sinqanz.sheaf",
  ]

  caveats <<~EOS
    Sheaf isn't signed with a paid Apple developer certificate yet.
    The first time you open it, close the warning, then go to
    System Settings › Privacy & Security and click Open Anyway.
  EOS
end
