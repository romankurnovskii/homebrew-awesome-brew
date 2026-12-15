class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/sp-darwin-arm64.gz"
      sha256 "8882de348e3212a766a1b7b15f209143a4183bb8af673e2dd4c35ec32a14cb8e"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/sp-darwin-amd64.gz"
      sha256 "aa2415dd1de3d4d0b48c170b7de7830419aba50b22f77a72f9a4b272f2c70a81"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/sp-linux-arm64.gz"
      sha256 "918ff94246989055af2fccec54c56d6d3ea0c3b47038b8e81a05627ad7dddd39"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/sp-linux-amd64.gz"
      sha256 "7d173a6ae8d597c4aacf458b8accdc71fbee82e4fe4903490f7cf763bec28db8"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
