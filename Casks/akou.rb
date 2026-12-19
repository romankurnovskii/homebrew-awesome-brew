cask "akou" do
  version "v1.8.3"

  url "https://github.com/GeiserX/akou/releases/download/v1.8.3/akou-1.8.3-macos-arm64.dmg"
  name "akou"
  desc "Call and meeting recorder that transcribes on the machine, with speaker labels"
  homepage "https://github.com/GeiserX/akou"
  sha256 "1ac06476506c7c14c8485c88e5a6280da7cbb47d8e1c418ff57e5e7d87567517"

  auto_updates true

  app "akou.app"

  zap trash: [
    "~/Library/Application Support/akou",
  ]
end
