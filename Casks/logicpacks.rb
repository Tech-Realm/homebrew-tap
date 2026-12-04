cask "logicpacks" do
  version "2.0.4"
  sha256 "61ab2dc40568c88057b2b41ef6e9645f1c200a76819c8ee81047fbc5594c1a5d"

  url "https://downloads.logicpacks.io/app/LogicPacks-#{version}.dmg"
  name "LogicPacks"
  desc "Menu-bar app for LogicPacks: packs, spaces, ledgers, preferences and sealed keys"
  homepage "https://logicpacks.io/"

  depends_on macos: :sonoma

  app "LogicPacks.app"

  uninstall quit: "io.logicpacks.app"

  zap trash: [
    "~/Library/Application Support/LogicPacks",
    "~/Library/Preferences/io.logicpacks.app.plist",
  ]

  caveats <<~EOS
    LogicPacks runs packs through the lp tool. Install it with:
      curl -fsSL https://logicpacks.io/lp.sh | sh
    or: pipx install logicpacks
  EOS
end
