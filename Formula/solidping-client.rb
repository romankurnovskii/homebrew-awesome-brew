class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/sp-darwin-arm64.gz"
      sha256 "4dfe7e5301f236bd868943325dc6116c9d14e4442b8638286fbc437c7031aa55"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/sp-darwin-amd64.gz"
      sha256 "fabf3739a7202b60a80414be6157a2b681a53145965602ee487b3f9c77fe61c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/sp-linux-arm64.gz"
      sha256 "460018f9725f061589adb5a77bf0ca0757a621f786ca9d2499c0b8d0bb83b4c3"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/sp-linux-amd64.gz"
      sha256 "707d3bb480ad82fffa51f516d8960a7da7ed03c01ade315d365cc9830daac862"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
