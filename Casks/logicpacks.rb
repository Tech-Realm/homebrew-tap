cask "logicpacks" do
  version "2.0.3"
  sha256 "0d3013d316c509e02e06b548c26725565ac933c394235a4885e2b009e8826d37"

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
