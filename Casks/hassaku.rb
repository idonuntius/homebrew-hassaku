# Homebrew cask for the Hassaku macOS app (Developer ID signed + notarized DMG).
#
# Source of the public tap repo `idonuntius/homebrew-hassaku` (this directory is copied there).
# The Hassaku monorepo is private, so its releases aren't publicly downloadable — the DMG made by
# scripts/release.sh is attached to the tap repo's own release `v<version>`, and `url` points there.
# At release time update version / sha256 (release.sh prints the DMG's SHA-256).
cask "hassaku" do
  version "0.3.0"
  sha256 "bb93095d4091370e2aa100d1cf70f189ea90938af81f6c355255670acd3d4b80"

  url "https://github.com/idonuntius/homebrew-hassaku/releases/download/v#{version}/Hassaku-#{version}.dmg"
  name "Hassaku"
  desc "Record multiple Android devices, an iPhone and app windows into one video"
  homepage "https://github.com/idonuntius/homebrew-hassaku"

  depends_on macos: :sonoma # macOS 14 or newer

  app "Hassaku.app"

  zap trash: "~/Library/Preferences/com.idonuntius.hassaku.plist"
end
