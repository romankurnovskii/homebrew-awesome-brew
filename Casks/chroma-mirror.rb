cask "chroma-mirror" do
  version "1.1.0"
  sha256 "6e4aa00b801d7b8558e5415a3d998a56a2adbdfc9322ac46f0798bae3690f445"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaMirror_macOS_Free_Universal.zip",
      verified: "github.com/haidood/chroma-release/"
  name "ChromaMirror"
  desc "Free forever real-time negative harmony and modal audio mirror (Universal AUv2 + VST3)"
  homepage "https://haidood.github.io/chroma-release/plugins/chromamirror/"

  conflicts_with cask: [
    "chroma-audio-au-suite",
    "chroma-audio-vst3-suite",
  ]
  depends_on macos: ">= :big_sur"

  artifact "ChromaMirror.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaMirror.component"
  artifact "ChromaMirror.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaMirror.vst3"

  caveats <<~'EOS'
    ChromaMirror is an unsigned (ad-hoc signed) indie C++ universal binary
    (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-mirror

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/ChromaMirror.component
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/VST3/ChromaMirror.vst3

    Then reopen your DAW and rescan Audio Units / VST3 plugins.
    In Logic Pro, run `killall -9 AudioComponentRegistrar` if the AU does not appear right away.

    More from Chroma Audio (one-time licenses, zero subscriptions, zero iLok):
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
