cask "sigil" do
  version "0.2.2"
  sha256 "54c5d06c1f8770d06a01f4d77e4c9fbdb0a42f145dd9331c0b7b55cc7a98b67b"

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
