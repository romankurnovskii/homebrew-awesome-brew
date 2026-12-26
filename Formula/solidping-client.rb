class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/sp-darwin-arm64.gz"
      sha256 "f77e636de187bb5c6ba71b3644df9f79bb6f8b384a4a2482f2ba05da41f58334"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/sp-darwin-amd64.gz"
      sha256 "4cd307221b7daa7387a2537765a3ebff3ddb1276f2d2efab588abbc919f5266f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/sp-linux-arm64.gz"
      sha256 "a8e84ec68d40bf0a6e96056e22842d697b0bbe66618644964d9a8a88dfa5f4bf"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/sp-linux-amd64.gz"
      sha256 "ec5f5725b151eccf5ca705575909ff96adf87475f9dda9340b9c62a13b542b4e"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
