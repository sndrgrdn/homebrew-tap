cask "gary-wm" do
  version "0.2.1"
  sha256 "eb8c441c1d3b4db55ef7e3238c97c6ffdbc6ce7dd002268ef63052d9f27897bb"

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
