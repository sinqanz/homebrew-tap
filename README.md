# Homebrew tap

Install my Mac apps with [Homebrew](https://brew.sh).

```sh
brew install --cask sinqanz/tap/notch-island
brew install --cask sinqanz/tap/macbuddy
brew install --cask sinqanz/tap/sheaf
```

| App | What it is |
|-----|------------|
| [Notch Island](https://github.com/sinqanz/notch-island) | A notch for every Mac, with live activities, a timer and your music one hover away |
| [MacBuddy](https://github.com/sinqanz/macbuddy) | Tiny pixel versions of Apple gear that follow your pointer around the desktop |
| [Sheaf](https://github.com/sinqanz/sheaf) | Merge, split, organize, sign and convert PDFs on your own computer, without uploading them. Also for Windows and Linux |

All apps are free and open source, and every release is built by GitHub Actions. They aren't signed with a paid Apple developer certificate yet, so the first time you open one, close the warning, then go to **System Settings › Privacy & Security** and click **Open Anyway**.

To update: `brew upgrade --cask notch-island macbuddy sheaf`. To remove an app and its settings: `brew uninstall --zap --cask notch-island`.
