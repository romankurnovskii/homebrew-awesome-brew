class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/sp-darwin-arm64.gz"
      sha256 "0e00f012cac3994618c2a27cd858a28c1de201cd32cf394a6a9b5b2617cd0e92"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/sp-darwin-amd64.gz"
      sha256 "7ce8777041c7ccf99944ea093de2bb25a4e0f9d34ff6b406b5e321425a6612d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/sp-linux-arm64.gz"
      sha256 "f0f88fbe60ac158add2091594a262b309a33bc224d5a2ae0bf1ab0edf8069be6"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/sp-linux-amd64.gz"
      sha256 "c272ea705ee68d675fb9d4db92a68ef0a3fbea02ce8b8316ee7cfa7eaae556cb"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
