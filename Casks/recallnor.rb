cask "recallnor" do
  version "1.1.1"
  sha256 "e9ad8c3763a9d8cb25bc1b5127b08bdf661ee21bb9045a361e11fb482279939e"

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
