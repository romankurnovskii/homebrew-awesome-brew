cask "encrypt0r-intel" do
  version "v3.12.73"

  url "https://github.com/kunalnagar/encrypt0r/releases/download/v3.12.73/encrypt0r-mac.zip"
  name "encrypt0r-intel"
  desc "encrypt0r App to encrypt and decrypt your files with a passphrase"
  homepage "https://github.com/kunalnagar/encrypt0r"
  sha256 "74c850f9e44502dbdc9f34898b3205872559284afd557d773be9bf5b2d2bc6d6"

  auto_updates true

  app "encrypt0r-intel.app"

  zap trash: [
    "~/Library/Application Support/encrypt0r-intel",
  ]
end
