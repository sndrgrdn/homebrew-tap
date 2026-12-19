cask "gary-wm" do
  version "0.1.0"
  sha256 "e7d23f46a633c38550f6c0a1cbd60324cf6361329bac30a0130be4fa1ecaffaa"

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
