cask "motas" do
  version "0.4.2"
  sha256 "881d58e416a706c4a8f925b6f153955a71f37ea9e0dc2784d4df923b54c01fb2"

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
    Motas is ad-hoc signed, not notarized. If macOS blocks the first launch,
    open System Settings → Privacy & Security and click Open Anyway.
    After each update macOS asks once to let Motas read its proxy
    credentials from Keychain: open the menu bar panel, click Allow…,
    then choose Always Allow.
  EOS
end
