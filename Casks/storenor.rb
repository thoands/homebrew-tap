cask "storenor" do
  version "1.2.0"
  sha256 "feffb14524ee3d9f43b4c95591804f3f675e0ed5d30186c9ba0a84ffa32d038f"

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
