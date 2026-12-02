cask "storenor" do
  version "1.3.0"
  sha256 "6ec3573cf0568d2b524d94ade1e33f5019a6f2f017491f3305d91183cd21dd66"

  url "https://storenor.de/download/Storenor-#{version}.dmg"
  name "Storenor"
  desc "Show App Store product pages as delivered per device, storefront and language"
  homepage "https://storenor.de/"

  livecheck do
    url "https://storenor.de/download/version.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  depends_on macos: :sonoma

  app "Storenor.app"

  zap trash: [
    "~/Library/Preferences/de.thoand.storenor.plist",
    "~/Library/Saved Application State/de.thoand.storenor.savedState",
  ]
end
