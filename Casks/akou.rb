cask "akou" do
  version "v1.10.0"

  url "https://github.com/GeiserX/akou/releases/download/v1.10.0/akou-1.10.0-macos-arm64.dmg"
  name "akou"
  desc "Call and meeting recorder that transcribes on the machine, with speaker labels"
  homepage "https://github.com/GeiserX/akou"
  sha256 "e8ea41c176263684c39279525fcf8745a4bf4effa92d212f809cf4026d95d53d"

  auto_updates true

  app "akou.app"

  zap trash: [
    "~/Library/Application Support/akou",
  ]
end
