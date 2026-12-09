class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/sp-darwin-arm64.gz"
      sha256 "10db5363dd7530e8027bf6fd9e678fc7d7559a58562680255f164231efb7760b"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/sp-darwin-amd64.gz"
      sha256 "857ecdfb610cb7dd7fa086dcdcbefd51b987ed94664bfabf885d013b30b72981"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/sp-linux-arm64.gz"
      sha256 "b554826297e43078ac4b3467ecd3632ac2b7c9a10619b6c2507f09ce3fe3ef61"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/sp-linux-amd64.gz"
      sha256 "ee336135835a9d6863e71d174e04c37001ae2076b87c841e99a99d268d1b472b"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
