cask "chroma-audio-vst3-suite" do
  version "2026.12.32"
  sha256 "52139802bd7d941a2b2c6c10317d4fd350b10a619d25ec2da097a96dd771750d"

  url "https://github.com/haidood/chroma-release/releases/download/v2026.12.26/ChromaAudio_macOS_Universal_VST3_Suite.dmg",
      verified: "github.com/haidood/chroma-release/"
  name "Chroma Audio Universal VST3 Suite"
  desc "All 25 Universal macOS VST3 instruments and effects (100% Win+Mac parity)"
  homepage "https://haidood.github.io/chroma-release/"

  conflicts_with cask: [
    "chroma-27",
    "chroma-mirror",
    "chroma-shave",
    "chroma-transient-shaper",
    "chroma-widener",
  ]
  depends_on macos: ">= :big_sur"

  artifact "Chroma27.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/Chroma27.vst3"
  artifact "ChromaComp.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaComp.vst3"
  artifact "ChromaCore.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaCore.vst3"
  artifact "ChromaCrush.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaCrush.vst3"
  artifact "ChromaDarkHeart.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDarkHeart.vst3"
  artifact "ChromaDeep.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDeep.vst3"
  artifact "ChromaDelay.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDelay.vst3"
  artifact "ChromaDesigner.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDesigner.vst3"
  artifact "ChromaDrive.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaDrive.vst3"
  artifact "ChromaEQ.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaEQ.vst3"
  artifact "ChromaFhaser.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaFhaser.vst3"
  artifact "ChromaLattice.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaLattice.vst3"
  artifact "ChromaMaster.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaMaster.vst3"
  artifact "ChromaMirror.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaMirror.vst3"
  artifact "ChromaPolygonal.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaPolygonal.vst3"
  artifact "ChromaPulse.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaPulse.vst3"
  artifact "ChromaScramble.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaScramble.vst3"
  artifact "ChromaShave.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaShave.vst3"
  artifact "ChromaSlice.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaSlice.vst3"
  artifact "ChromaTransientShaper.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaTransientShaper.vst3"
  artifact "ChromaVerb.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaVerb.vst3"
  artifact "ChromaVeyra.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaVeyra.vst3"
  artifact "ChromaVoice.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaVoice.vst3"
  artifact "ChromaWidener.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaWidener.vst3"
  artifact "ChromaX.vst3",
           target: "/Library/Audio/Plug-Ins/VST3/ChromaX.vst3"

  caveats <<~'EOS'
    Chroma Audio VST3 Suite binaries are unsigned (ad-hoc signed) indie C++ universal
    builds (Apple Silicon M1-M4 arm64 + Intel x86_64), pinned to exact SHA-256
    checksums from GitHub Release v2026.12.26:
      https://github.com/haidood/chroma-release/releases/tag/v2026.12.26

    To bypass macOS Gatekeeper quarantine on install, pass --no-quarantine:
      brew install --cask --no-quarantine chroma-audio-vst3-suite

    Licensing (5 plugins free forever; 14-day trial on paid plugins, zero iLok):
      New Year Studio Pass ($0): https://chroma-cdn.chromaaudio.workers.dev/pass
      Indie Mix Pack ($5):       https://chroma-cdn.chromaaudio.workers.dev/buy?sku=CHRM-SUPPORTER-5
      Complete Suite ($15):      https://chroma-cdn.chromaaudio.workers.dev/buy
  EOS
end
