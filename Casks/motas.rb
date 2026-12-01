cask "motas" do
  version "0.4.1"
  sha256 "dac16b74436699f642032cac11dd3817334e5b832306b755ae342f2b1bf629a6"

  url "https://github.com/dinhkarate/Motas/releases/download/v#{version}/Motas-#{version}.zip"
  name "Motas"
  desc "Menu bar AI quota monitor for CLIProxyAPI, 9Router and Orca accounts"
  homepage "https://github.com/dinhkarate/Motas"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Motas.app"
  binary "#{appdir}/Motas.app/Contents/MacOS/Motas", target: "motas"

  zap trash: [
    "~/Library/Application Support/Motas",
    "~/Library/Group Containers/group.dev.motas",
    "~/Library/Preferences/dev.motas.app.plist",
  ]

  caveats <<~EOS
    Motas is ad-hoc signed, not notarized. Install with:
      brew install --cask --no-quarantine dinhkarate/motas/motas
    After each update macOS asks once to let Motas read its proxy
    credentials from Keychain: open the menu bar panel, click Allow…,
    then choose Always Allow.
  EOS
end
