cask "2100laike" do
  arch arm: "aarch64"

  version "1.0.5"
  sha256 arm: "8279b3290f4943bf3e2cf54b0f1ac10b98611e49595d30aab57cfb7365e9b5ef"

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
