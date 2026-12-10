cask "netpad-intel" do
  version "v0.12.0"

  url "https://github.com/tareqimbasher/NetPad/releases/download/v0.12.0/netpad-0.12.0-mac-x64.zip"
  name "NetPad-intel"
  desc "Robotics visualization and debugging"
  homepage "https://github.com/tareqimbasher/NetPad"
  sha256 "c361095a9a15f677f3f48a264b5fed897080c8970522cca1af98d88a2ac1420c"

  auto_updates true

  app "NetPad-intel.app"

  zap trash: [
    "~/Library/Application Support/netpad-intel",
  ]
end
