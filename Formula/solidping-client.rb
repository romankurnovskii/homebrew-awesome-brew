class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/sp-darwin-arm64.gz"
      sha256 "7ffbddd0affd8b9649cf94a5ebc7f8718138868e4040735f55cce0d36cbbf521"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/sp-darwin-amd64.gz"
      sha256 "3dbe03efe8fda41e9ff7e2389eb4ffcf0682000eec71d619e157a0a7eb70cb0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/sp-linux-arm64.gz"
      sha256 "00635a3cc5f33c922b8d314462c16cf258f41b4cca2dbe6e13b9d5cc8df54106"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/sp-linux-amd64.gz"
      sha256 "8e9f76d417fb4e9781b7689a73414edb6ccd2e7100a0b14ef3d5a7f69b173484"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
