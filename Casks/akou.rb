cask "akou" do
  version "v1.8.2"

  url "https://github.com/GeiserX/akou/releases/download/v1.8.2/akou-1.8.2-macos-arm64.dmg"
  name "akou"
  desc "Call and meeting recorder that transcribes on the machine, with speaker labels"
  homepage "https://github.com/GeiserX/akou"
  sha256 "d8837d15411d38403922c2db33c5937c86f96c635431546641a83c7dbef5e49a"

  auto_updates true

  app "akou.app"

  zap trash: [
    "~/Library/Application Support/akou",
  ]
end
