cask "gary-wm" do
  version "0.1.1"
  sha256 "175733ec19ea6a8c68fdc9a38ee4a0b43bda8df20daee6d36250f14fc30ffec6"

  url "https://github.com/sndrgrdn/gary-wm/releases/download/v#{version}/GaryWM-#{version}.zip"
  name "Gary WM"
  desc "Tiling window manager with virtual workspaces"
  homepage "https://github.com/sndrgrdn/gary-wm"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "GaryWM.app"
  binary "#{appdir}/GaryWM.app/Contents/MacOS/gary-wm"

  uninstall quit: "com.sndrgrdn.gary-wm"

  zap trash: [
    "~/.config/gary/wm.toml",
    "~/Library/Application Support/gary-wm",
    "~/Library/Logs/gary-wm.log",
  ]

  caveats <<~EOS
    Open Gary WM and grant Accessibility (and System & App Protection Override on macOS 27.3+):
      open -a "Gary WM"
      gary-wm doctor
  EOS
end
