cask "akou" do
  version "v1.8.0"

  url "https://github.com/GeiserX/akou/releases/download/v1.8.0/akou-1.8.0-macos-arm64.dmg"
  name "akou"
  desc "Call and meeting recorder that transcribes on the machine, with speaker labels"
  homepage "https://github.com/GeiserX/akou"
  sha256 "a9ffb12ce1ed29bd7081ac522b2751fe9dd6d7600bccad30703b8d066dbaba70"

  auto_updates true

  app "akou.app"

  zap trash: [
    "~/Library/Application Support/akou",
  ]
end
