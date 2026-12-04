cask "logicpacks" do
  version "2.0.2"
  sha256 "a9c449011d756e2b3914335d320cdbebf10bf95abfa7d85add57bf3b47945fc9"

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
