cask "recallnor" do
  version "2.0.0"
  sha256 "be77d44988d18fba54c39de666acd398ff2c5533b75b33721a03fc2a6a53ba5a"

  url "https://recallnor.com/download/Recallnor-#{version}.dmg"
  name "Recallnor"
  desc "Keeps, searches and restores Claude Code sessions"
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
