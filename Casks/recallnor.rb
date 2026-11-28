cask "recallnor" do
  version "1.1.0"
  sha256 "1d1806a630d50ee5c347103949ed1aee4d43db93780f5c31d3f8d71736617bcc"

  url "https://recallnor.com/download/Recallnor-#{version}.dmg"
  name "Recallnor"
  desc "Search, favourite and hand over your Claude Code chat history"
  homepage "https://recallnor.com/"

  livecheck do
    url "https://recallnor.com/download/version.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :sonoma

  app "Recallnor.app"

  # Bewusst ohne Application Support: dort liegt das Archiv der Chats, das nicht mitgelöscht werden soll.
  zap trash: [
    "~/Library/Preferences/de.thoand.recallnor.plist",
    "~/Library/Saved Application State/de.thoand.recallnor.savedState",
  ]
end
