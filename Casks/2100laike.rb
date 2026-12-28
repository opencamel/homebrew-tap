cask "2100laike" do
  arch arm: "aarch64"

  version "1.7.0"
  sha256 arm: "7f9e4175b06e1ec50d28c99ca3a8b2893386f3cb697dc9e664e604c1214b5d2b"

  url "https://release.2100laike.com/desktop/releases/v#{version}/2100laike_#{version}_#{arch}.dmg"
  name "2100laike"
  desc "Local-first reading and knowledge workspace"
  homepage "https://www.2100laike.com/"

  # The app updates itself in place; `brew upgrade` leaves it alone.
  auto_updates true

  # Signed ad hoc and not notarized: macOS asks once before the first launch
  # (System Settings > Privacy & Security > Open Anyway).
  app "2100laike.app"

  depends_on arch: :arm64
  depends_on macos: ">= :catalina"
end
