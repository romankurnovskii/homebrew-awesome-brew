class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/sp-darwin-arm64.gz"
      sha256 "47d32ce302bf5305ae5500dce3572c75367ae9dcc815746028a9fedd8bab46d4"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/sp-darwin-amd64.gz"
      sha256 "9b70b7b9a60a8d040f6bc50f9d023fd089331b9f35f1f915c4b771d6716b33ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/sp-linux-arm64.gz"
      sha256 "ac375c0bcb53def23317860e78532b6b359aee690a2e90fb21c4cc391118d986"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/sp-linux-amd64.gz"
      sha256 "0f6dff4999226ac62d387cfd30f3d04aed92da478097edda0a7307c2218d5534"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
