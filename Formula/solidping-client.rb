class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.72.0/sp-darwin-arm64.gz"
      sha256 "0fd5d4be5339de31919188e9073c447d2529a469fb02296d73bba4f07ff1aa13"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.72.0/sp-darwin-amd64.gz"
      sha256 "2e992a33d0c3462f66fa492eeea251fd44d08e4a5ff994f65b24dd31aa11b0f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.72.0/sp-linux-arm64.gz"
      sha256 "9425bdd39b3204f524f57f08eb1dff4bdf6b80a1dde194f6bd7d81789be2c804"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.72.0/sp-linux-amd64.gz"
      sha256 "61c514afdc720e12e6708e9cdbdf37442e3e74c00980fad5447615a9c29f1f8e"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
