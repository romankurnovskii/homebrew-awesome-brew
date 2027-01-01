cask "akou" do
  version "v1.11.0"

  url "https://github.com/GeiserX/akou/releases/download/v1.11.0/akou-1.11.0-macos-arm64.dmg"
  name "akou"
  desc "Call and meeting recorder that transcribes on the machine, with speaker labels"
  homepage "https://github.com/GeiserX/akou"
  sha256 "4d5ffd74109352fcf40d3dd72ca5a6a0876db2fb29fc814e7e4cb875ca11e696"

  auto_updates true

  app "akou.app"

  zap trash: [
    "~/Library/Application Support/akou",
  ]
end
