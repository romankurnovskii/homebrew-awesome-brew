cask "chroma-widener" do
  version "3.1.0"
  sha256 "6a4a53da91035dd4695fa4f81c0e07909d9f0ddd18e07db5b58f12f8543f6012"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaWidener_macOS_Free_Universal.zip",
      verified: "github.com/haidood/chroma-release/"
  name "ChromaWidener"
  desc "Free forever comb-free stereo widener and sub-bass anchor (Universal AUv2 + VST3)"
  homepage "https://haidood.github.io/chroma-release/free-vst-plugins/"

  conflicts_with cask: [
    "chroma-audio-au-suite",
    "chroma-audio-vst3-suite",
  ]
  depends_on macos: ">= :big_sur"

  artifact "ChromaWidener.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaWidener.component"
  artifact "ChromaWidener.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaWidener.vst3"

  caveats <<~'EOS'
    ChromaWidener is an unsigned (ad-hoc signed) indie C++ universal binary
    (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-widener

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/ChromaWidener.component
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/VST3/ChromaWidener.vst3

    Then reopen your DAW and rescan Audio Units / VST3 plugins.
    In Logic Pro, run `killall -9 AudioComponentRegistrar` if the AU does not appear right away.

    More from Chroma Audio (one-time licenses, zero subscriptions, zero iLok):
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
