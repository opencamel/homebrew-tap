cask "2100laike" do
  arch arm: "aarch64"

  version "1.8.1"
  sha256 arm: "92ee64dc951398c9a4888be1e1b1366888bb1ed07ec3e6180d917c714b7c5135"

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
