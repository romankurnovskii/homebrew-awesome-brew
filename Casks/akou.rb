cask "akou" do
  version "v1.9.0"

  url "https://github.com/GeiserX/akou/releases/download/v1.9.0/akou-1.9.0-macos-arm64.dmg"
  name "akou"
  desc "Call and meeting recorder that transcribes on the machine, with speaker labels"
  homepage "https://github.com/GeiserX/akou"
  sha256 "7aa1811da163af0d8368f0418c5ca0ac250d421abc62226e037b2fcbe58e80da"

  auto_updates true

  app "akou.app"

  zap trash: [
    "~/Library/Application Support/akou",
  ]
end
