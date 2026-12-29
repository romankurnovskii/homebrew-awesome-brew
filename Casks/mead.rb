cask "mead" do
  arch arm: "arm64", intel: "amd64"

  version "3.6.0"
  sha256 arm:   "f7b4a076e9c887d9060ff19f8ce5b2163085e8bbbd86ed018274993666f3f4c9",
         intel: "743c7d275b085e82bc9490481476659a97265c585bc38db6d70ef62d665b9b8e"

  url "https://github.com/DaKiLloTh/homebrew-mead/releases/download/v#{version}/mead-v#{version}-macos-#{arch}.dmg"
  name "mead"
  desc "Native Homebrew GUI for macOS"
  homepage "https://getmead.app"

  depends_on macos: :ventura

  app "mead.app"

  # mead's release builds are ad-hoc signed but not notarized (no paid Apple Developer ID), so a
  # plain download would get Gatekeeper-quarantined and refuse to launch on
  # first open. Homebrew's own --no-quarantine flag for the official
  # homebrew-cask repo is being retired (see Homebrew/brew#20755) as part of
  # tightening what that repo accepts, but a third-party tap's own cask
  # definition isn't bound by that policy -- stripping the quarantine
  # attribute ourselves in postflight_steps, on our own tap, achieves the same
  # practical outcome without depending on a flag Homebrew is removing.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/mead.app"]
  end

  zap trash: [
    "~/Library/Application Support/mead",
    "~/Library/Saved Application State/com.wails.mead.savedState",
  ]

  caveats do
    <<~EOS
      Report problems at https://github.com/DaKiLloTh/mead/issues

      Release notes: https://github.com/DaKiLloTh/mead/releases/tag/v#{version}
    EOS
  end
end
