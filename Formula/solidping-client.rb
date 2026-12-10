class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/sp-darwin-arm64.gz"
      sha256 "15698c873492429911eaba3a7944648b2d4f0e56bb77306731bdc72e13a51f5f"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/sp-darwin-amd64.gz"
      sha256 "669acaae861e1cbfc2edabc5b5b4c84789426b25c338b58b2209398233f34ca2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/sp-linux-arm64.gz"
      sha256 "561497a638c22661e03a1303b1aa8b2362b12b800046b20d8965c40600b19de5"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/sp-linux-amd64.gz"
      sha256 "58e23b6c54b91a169b47b6dd17869c308f47a541cf24a6432eec94a1e3630ef7"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
