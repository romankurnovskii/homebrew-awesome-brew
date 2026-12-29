cask "chroma-audio-au-suite" do
  version "2026.12.32"
  sha256 "111b0f0528b55f35c13fdd1dbb40ba172c5201dfed5de78df05369008996ca5a"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaAudio_macOS_Universal_AU_Suite.dmg",
      verified: "github.com/haidood/chroma-release/"
  name "Chroma Audio Universal AU Suite"
  desc "All 26 Universal macOS Audio Unit v2 instruments and effects (100% Win+Mac parity)"
  homepage "https://haidood.github.io/chroma-release/"

  conflicts_with cask: [
    "chroma-27",
    "chroma-mirror",
    "chroma-shave",
    "chroma-transient-shaper",
    "chroma-widener",
  ]
  depends_on macos: ">= :big_sur"

  artifact "Chroma27.component",
           target: "/Library/Audio/Plug-Ins/Components/Chroma27.component"
  artifact "ChromaComp.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaComp.component"
  artifact "ChromaCore.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaCore.component"
  artifact "ChromaCrush.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaCrush.component"
  artifact "ChromaDarkHeart.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDarkHeart.component"
  artifact "ChromaDeep.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDeep.component"
  artifact "ChromaDelay.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDelay.component"
  artifact "ChromaDesigner.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDesigner.component"
  artifact "ChromaDrive.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaDrive.component"
  artifact "ChromaEQ.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaEQ.component"
  artifact "ChromaFhaser.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaFhaser.component"
  artifact "ChromaLattice.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaLattice.component"
  artifact "ChromaMaster.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaMaster.component"
  artifact "ChromaMirror.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaMirror.component"
  artifact "ChromaPolygonal.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaPolygonal.component"
  artifact "ChromaPulse.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaPulse.component"
  artifact "ChromaScramble.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaScramble.component"
  artifact "ChromaShave.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaShave.component"
  artifact "ChromaSlice.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaSlice.component"
  artifact "ChromaTransientShaper.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaTransientShaper.component"
  artifact "ChromaVerb.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVerb.component"
  artifact "ChromaVeyra.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVeyra.component"
  artifact "ChromaVoice.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVoice.component"
  artifact "ChromaVoiceFX.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaVoiceFX.component"
  artifact "ChromaWidener.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaWidener.component"
  artifact "ChromaX.component",
           target: "/Library/Audio/Plug-Ins/Components/ChromaX.component"

  caveats <<~'EOS'
    Chroma Audio AU Suite binaries are unsigned (ad-hoc signed) indie C++ universal
    builds (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-audio-au-suite

    Refresh the Logic Pro / GarageBand Audio Unit cache after installing:
      killall -9 AudioComponentRegistrar

    Licensing (5 plugins free forever; 14-day trial on paid plugins, zero iLok):
      New Year Studio Pass ($0): https://chroma-cdn.chromaaudio.workers.dev/pass
      Indie Mix Pack ($5):       https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15):      https://chroma-cdn.chromaaudio.workers.dev/buy
  EOS
end
