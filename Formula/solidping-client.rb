class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/sp-darwin-arm64.gz"
      sha256 "1ce853b6b4d274f3b911255d450e68dcc3666c1378596bace2fdca1e051516f1"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/sp-darwin-amd64.gz"
      sha256 "2f77863ede65efc9568c478531e5d598599a6f53947f05e1eb200b4584fb082e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/sp-linux-arm64.gz"
      sha256 "e99dbc8f42f23b6e2e76219713d2b94e83444e88c949de1793ca0d87b24560cc"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/sp-linux-amd64.gz"
      sha256 "400d477b8a5b47b2498471be59e11c4162b6d04caf5f2a066d84db43f8701c09"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
