class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/sp-darwin-arm64.gz"
      sha256 "8ba5ead7556d6a65626c2dd827a35a4cc6dd87a19b694daeba798fb381efb36c"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/sp-darwin-amd64.gz"
      sha256 "f3b5a91e5ae5ce356d58d4c171a35c77b84d3cba9eabc37030a4429cc00c7ba9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/sp-linux-arm64.gz"
      sha256 "29f092670726b889cc3709b6d2f8bef4a18dcf354c82308e59aadd9b57d619b0"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/sp-linux-amd64.gz"
      sha256 "b546f14574688096061435ffbfada5e1d3ad69d67a3e35e8d7a165c51d83308d"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
