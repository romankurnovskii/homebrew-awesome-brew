class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/sp-darwin-arm64.gz"
      sha256 "869f1245f84100edca2d78ff2c2b717049a5796b3fe972161ff6c77a17484857"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/sp-darwin-amd64.gz"
      sha256 "1ca94e993d6f8686d58f422e8bdf2736601bd40c9dd0c61bc2305b5b99471676"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/sp-linux-arm64.gz"
      sha256 "45314e18753e563349826b0eba6da7c73a10d2bbe0bcf6880ee2d0050a1b0d4f"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/sp-linux-amd64.gz"
      sha256 "b04469ba98de7e81672d0926545186acdb24f0770ad49b1c279bfac1d65a4a48"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
