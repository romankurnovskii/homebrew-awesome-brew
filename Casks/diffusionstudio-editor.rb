cask "diffusionstudio-editor" do
  version "v0.216.1"

  url "https://github.com/diffusionstudio/editor/releases/download/v0.216.1/Diffusion-Studio-arm64.dmg"
  name "diffusionstudio-editor"
  desc "Turn your agent into a professional video editor"
  homepage "https://github.com/diffusionstudio/editor"
  sha256 "088257bff7144906cf031474cb4c61049d9a0433ea1fc591bdd39bf75a29690e"

  auto_updates true

  app "diffusionstudio-editor.app"

  zap trash: [
    "~/Library/Application Support/diffusionstudio-editor",
  ]
end
