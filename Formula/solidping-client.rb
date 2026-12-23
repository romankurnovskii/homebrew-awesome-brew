class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/sp-darwin-arm64.gz"
      sha256 "459948efc35234d1f668870f1c2173e0fb00f1cd0ddc0b82d256e33bcf757540"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/sp-darwin-amd64.gz"
      sha256 "4a7d0254a0f6228d7a98bfff94c7d3c68fe1a2dfc99529f08aa073c32811fb82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/sp-linux-arm64.gz"
      sha256 "f999ac40cd3b30848017da1ef2846dd23be5f7391b85282a76bbd7bce1e298dc"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/sp-linux-amd64.gz"
      sha256 "2425d387ad434ad13e80d62b57c97d97533cca02a0baf5d45b7ca03b9306c464"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
