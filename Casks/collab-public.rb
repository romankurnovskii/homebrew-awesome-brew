cask "collab-public" do
  version "v0.9.2"

  url "https://github.com/collabs-inc/collab-canvas/releases/download/v0.9.2/Collaborator-0.9.2-x64-mac.zip"
  name "collab-public"
  desc "Collaborator is a place to create with agents www.collaborator.bot"
  homepage "https://github.com/collaborator-ai/collab-public"
  sha256 "387c82c07304018ee50edddcbaece0cff4da08253538ca45c63352ca6f182b8f"

  auto_updates true

  app "collab-public.app"

  zap trash: [
    "~/Library/Application Support/collab-public",
  ]
end
