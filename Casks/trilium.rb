cask "trilium" do
  version "v0.109.0"

  url "https://github.com/TriliumNext/Trilium/releases/download/v0.109.0/TriliumNotes-v0.109.0-macos-arm64.zip"
  name "trilium"
  desc "Build your personal knowledge base with Trilium Notes"
  homepage "https://github.com/zadam/trilium"
  sha256 "f587ed3ff61bda7aa345a4ee013713d575060de3a243273272b86a595f8b3179"

  auto_updates true

  app "trilium.app"

  zap trash: [
    "~/Library/Application Support/trilium",
  ]
end
