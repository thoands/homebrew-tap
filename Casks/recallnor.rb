cask "recallnor" do
  version "1.2.0"
  sha256 "a8cf1c923fa28bba3097ba9ab6f183743179d0fbcafa3c73de4226a2d619f61f"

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
