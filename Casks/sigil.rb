cask "sigil" do
  version "0.1.0"
  sha256 "4a52ac34fdf128f5f40186a5b2984af8b2b5628b2e56a4a2a1139a08fcdbf0f0"

  url "https://github.com/sndrgrdn/sigil/releases/download/v#{version}/Sigil-#{version}.zip"
  name "Sigil"
  desc "Native Spotlight-style launcher written in Blood"
  homepage "https://github.com/sndrgrdn/sigil"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Sigil.app"

  uninstall quit: "com.sndrgrdn.sigil"

  zap trash: "~/Library/Application Support/sigil"

  caveats <<~EOS
    Disable macOS Spotlight's Cmd+Space shortcut in System Settings > Keyboard > Keyboard Shortcuts > Spotlight so Sigil can register Cmd+Space, then launch:
      open -a Sigil
  EOS
end
