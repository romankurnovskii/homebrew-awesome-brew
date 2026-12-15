cask "mead" do
  arch arm: "arm64", intel: "amd64"

  version "0.15.1"
  sha256 arm:   "dd25947865f2b6d49178be9bf5f4ad8cd9a42a8710e7981b65119b91794aa36f",
         intel: "b5083a603038e2b4ca044bfddf55dc6f9292e95259ce80e3373d07b31ef639bc"

  url "https://github.com/DaKiLloTh/homebrew-mead/releases/download/v#{version}/mead-v#{version}-macos-#{arch}.dmg"
  name "mead"
  desc "Native Homebrew GUI for macOS"
  homepage "https://getmead.app"

  depends_on macos: :sonoma

  app "mead.app"

  # mead's release builds are unsigned (no paid Apple Developer ID), so a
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
      mead is in beta: expect the odd bug until it reaches a stable 1.0.
      Report problems at https://github.com/DaKiLloTh/mead/issues

      Release notes: https://github.com/DaKiLloTh/mead/releases/tag/v#{version}
    EOS
  end
end
