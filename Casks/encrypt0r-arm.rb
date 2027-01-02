cask "encrypt0r-arm" do
  version "v3.12.73"

  url "https://github.com/kunalnagar/encrypt0r/releases/download/v3.12.73/encrypt0r-mac-m1.zip"
  name "encrypt0r-arm"
  desc "encrypt0r App to encrypt and decrypt your files with a passphrase"
  homepage "https://github.com/kunalnagar/encrypt0r"
  sha256 "5bff250947ec0ebb78694315ee095774e3104f13f06245bfc2cc523348f36b24"

  auto_updates true

  app "encrypt0r-arm.app"

  zap trash: [
    "~/Library/Application Support/encrypt0r-arm",
  ]
end
