cask "stenografista" do
  version "1.35.4"
  sha256 "684ed8ab89559cb36d298acc19fd2bc9e442b8e32ee9cb7fa46c09f3980f2325"

  url "https://github.com/pantafive/stenografista/releases/download/v#{version}/Stenografista.dmg",
      verified: "github.com/pantafive/stenografista/"
  name "Stenografista"
  desc "Local recording and transcription for meetings and audio files"
  homepage "https://stenografista.com/"

  livecheck do
    url "https://dl.stenografista.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Stenografista.app"
end
