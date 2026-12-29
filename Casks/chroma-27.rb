cask "chroma-27" do
  version "1.0.0"
  sha256 "2402a85bc5c3cb093bba99a8f64609b3bb98701aaa18816fa5e0bf77da97e432"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/Chroma27_macOS_Free_Universal.zip",
      verified: "github.com/haidood/chroma-release/"
  name "Chroma27"
  desc "Free forever liquid-prism multi-processor with glass halo and sub anchor (Universal AUv2 + VST3)"
  homepage "https://haidood.github.io/chroma-release/plugins/chroma27/"

  conflicts_with cask: [
    "chroma-audio-au-suite",
    "chroma-audio-vst3-suite",
  ]
  depends_on macos: ">= :big_sur"

  artifact "Chroma27.component",
           target: "/Library/Audio/Plug-Ins/Components/Chroma27.component"
  artifact "Chroma27.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/Chroma27.vst3"

  caveats <<~'EOS'
    Chroma27 is an unsigned (ad-hoc signed) indie C++ universal binary
    (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-27

    If already installed without --no-quarantine, clear quarantine manually:
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/Components/Chroma27.component
      sudo xattr -dr com.apple.quarantine /Library/Audio/Plug-Ins/VST3/Chroma27.vst3

    Then reopen your DAW and rescan Audio Units / VST3 plugins.
    In Logic Pro, run `killall -9 AudioComponentRegistrar` if the AU does not appear right away.

    More from Chroma Audio (one-time licenses, zero subscriptions, zero iLok):
      Indie Mix Pack ($5): https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15): https://chroma-cdn.chromaaudio.workers.dev/buy
      Studio Discord: https://discord.gg/PkSZBJ6uTU
  EOS
end
