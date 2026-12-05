class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/sp-darwin-arm64.gz"
      sha256 "f7bf5dd5c4101615c3ea2eb0a25797d52ef7638f600a3d51ddefc86e7ca810f3"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/sp-darwin-amd64.gz"
      sha256 "6162a430d117607166358e91505321ef8a316729c916dfb17b499f94b062931c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/sp-linux-arm64.gz"
      sha256 "ac7bf2f70faebc990a4c7d390360b106e4f8a3d72cf62e17749d2e52d43f1332"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/sp-linux-amd64.gz"
      sha256 "19405a15305299685bccf16156ea5b5c92007abc8b785945b5245b6372277b5b"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
