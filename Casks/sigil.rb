cask "sigil" do
  version "0.2.1"
  sha256 "402cd96b11356fac2c86f45d8e00a99b25b4308060285c3d4e05b3276317b03f"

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
