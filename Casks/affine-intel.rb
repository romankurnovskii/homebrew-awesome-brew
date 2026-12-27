cask "affine-intel" do
  version "v0.27.5"

  url "https://github.com/toeverything/AFFiNE/releases/download/v0.27.5/affine-0.27.5-stable-macos-x64.dmg"
  name "AFFiNE-intel"
  desc "Knowledge base that brings planning, sorting and creating all together. Notion and Miro."
  homepage "https://github.com/toeverything/AFFiNE"
  sha256 "ed1cd9457640a88c797b8fa11c0c6e4e82ada51a91ff104d1ae772698a67f468"

  auto_updates true

  app "AFFiNE-intel.app"

  zap trash: [
    "~/Library/Application Support/affine-intel",
  ]
end
