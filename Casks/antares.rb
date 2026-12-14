cask "antares" do
  version "v1.0.0"

  url "https://github.com/antares-sql/antares/releases/download/v1.0.0/Antares-1.0.0-mac_arm64.zip"
  name "antares"
  desc "A modern, fast and productivity driven SQL client with a focus in UX."
  homepage "https://github.com/antares-sql/antares"
  sha256 "3b4d63bf39e22ff856a7bf5b4daf4076786adbde2a0b2f5010a80e009ae9279f"

  auto_updates true

  app "antares.app"

  zap trash: [
    "~/Library/Application Support/antares",
  ]
end
