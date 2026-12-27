cask "affine-arm" do
  version "v0.27.5"

  url "https://github.com/toeverything/AFFiNE/releases/download/v0.27.5/affine-0.27.5-stable-macos-arm64.dmg"
  name "AFFiNE-arm"
  desc "Knowledge base that brings planning, sorting and creating all together. Notion and Miro."
  homepage "https://github.com/toeverything/AFFiNE"
  sha256 "79ff9ab529799194f4044f101c7202d4ce55337c90de53029d783094cf12541a"

  auto_updates true

  app "AFFiNE-arm.app"

  zap trash: [
    "~/Library/Application Support/affine-arm",
  ]
end
