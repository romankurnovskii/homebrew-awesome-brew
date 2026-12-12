cask "trilium" do
  version "v0.108.1"

  url "https://github.com/TriliumNext/Trilium/releases/download/v0.108.1/TriliumNotes-v0.108.1-macos-arm64.zip"
  name "trilium"
  desc "Build your personal knowledge base with Trilium Notes"
  homepage "https://github.com/zadam/trilium"
  sha256 "98ecd084cdb316373512983da0e455174d0fd106d69b2d5ba6f1ed7d6b73459e"

  auto_updates true

  app "trilium.app"

  zap trash: [
    "~/Library/Application Support/trilium",
  ]
end
