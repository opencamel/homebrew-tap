cask "2100laike" do
  arch arm: "aarch64"

  version "1.8.3"
  sha256 arm: "284b271da8dcb66ddbe1d27cb3ecc84191f930fbaa70efec8ad71e2c8ebf4c8b"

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
