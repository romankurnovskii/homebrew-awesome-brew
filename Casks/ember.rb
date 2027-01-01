cask "ember" do
  version "0.1.0"
  sha256 "a7d6012e802dc0954a8f3d744037c764b7dec1dfd92e5bba2a1e69ead12a2f26"

  url "https://github.com/Yvsleyen00941/Ember/releases/download/v#{version}/Ember-macOS-v#{version}.zip"
  name "Ember"
  desc "Shows which app is making the computer hot or filling its memory"
  homepage "https://yorben.me/ember/"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Ember.app"

  uninstall quit: "com.yorben.Ember"

  zap trash: "~/Library/Preferences/com.yorben.Ember.plist"
end
