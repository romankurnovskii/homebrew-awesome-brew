cask "trilium" do
  version "v0.109.1"

  url "https://github.com/TriliumNext/Trilium/releases/download/v0.109.1/TriliumNotes-v0.109.1-macos-arm64.zip"
  name "trilium"
  desc "Build your personal knowledge base with Trilium Notes"
  homepage "https://github.com/zadam/trilium"
  sha256 "9e901f0f03483444f160fb8333f17940333212219c7a2d52452d04085f76bdf5"

  auto_updates true

  app "trilium.app"

  zap trash: [
    "~/Library/Application Support/trilium",
  ]
end
