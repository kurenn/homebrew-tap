cask "trawl" do
  arch arm: "aarch64", intel: "x64"

  version "0.6.2"
  sha256 arm:   "ac90573c16a7f6eb24c7af397f800abc81d3541112856fe608be5d5f2fc53e17",
         intel: "398e98ad1c2ae022eb5e3d7755ead2335771364801b4725712dc732bc4196fdb"

  url "https://github.com/kurenn/trawl/releases/download/v#{version}/Trawl_#{version}_#{arch}.dmg",
      verified: "github.com/kurenn/trawl/"
  name "Trawl"
  desc "Sync Google Drive & pCloud folders by link into a local library (rclone-backed)"
  homepage "https://github.com/kurenn/trawl"

  # rclone ships inside the app as a Tauri sidecar — no separate dependency.

  app "Trawl.app"

  zap trash: [
    "~/Library/Application Support/com.trawl.app",
  ]
end
