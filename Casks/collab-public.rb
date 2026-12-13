cask "collab-public" do
  version "v0.9.1"

  url "https://github.com/collabs-inc/collab-public/releases/download/v0.9.1/Collaborator-0.9.1-x64-mac.zip"
  name "collab-public"
  desc "Collaborator is a place to create with agents www.collaborator.bot"
  homepage "https://github.com/collaborator-ai/collab-public"
  sha256 "e92b47d622a7c2bb3d690595d982b2852b8b7abea7563ed980fbd6f2543f8b8d"

  auto_updates true

  app "collab-public.app"

  zap trash: [
    "~/Library/Application Support/collab-public",
  ]
end
