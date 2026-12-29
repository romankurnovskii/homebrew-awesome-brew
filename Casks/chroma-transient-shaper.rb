cask "chroma-transient-shaper" do
  version "3.0.0"
  sha256 "026b8fa0e6aed842a06225ece36af2631d48d8428cd170a37790083251545f22"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaTransientShaper_macOS_Free_Universal.zip",
      verified: "github.com/haidood/chroma-release/"
  name "ChromaTransientShaper"
  desc "Free forever clip-residue tuned air and adaptive sub shaper (Universal AUv2 + VST3)"
  homepage "https://haidood.github.io/chroma-release/plugins/chromashave/"

  conflicts_with cask: [
    "chroma-audio-au-suite",
    "chroma-audio-vst3-suite",
  ]
  depends_on macos: ">= :big_sur"

  artifact "ChromaTransientShaper.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaTransientShaper.component"
  artifact "ChromaTransientShaper.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaTransientShaper.vst3"

  caveats <<~'EOS'
    ChromaTransientShaper is an unsigned (ad-hoc signed) indie C++ universal binary
    (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-shave

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/ChromaTransientShaper.component
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/VST3/ChromaTransientShaper.vst3

    Then reopen your DAW and rescan Audio Units / VST3 plugins.
    In Logic Pro, run `killall -9 AudioComponentRegistrar` if the AU does not appear right away.

    More from Chroma Audio (one-time licenses, zero subscriptions, zero iLok):
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
