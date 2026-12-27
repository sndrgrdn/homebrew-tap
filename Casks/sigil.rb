cask "sigil" do
  version "0.2.0"
  sha256 "616e5785f208752253f03f149be92e800f6eef3c4a881d47fc0454d32eca1321"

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
