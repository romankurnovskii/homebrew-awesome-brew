class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/sp-darwin-arm64.gz"
      sha256 "8d2bf18141f3f2fc0d0b7510912aad3e878dacd829e94871300d8e614f61440a"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/sp-darwin-amd64.gz"
      sha256 "8438c369c801939afabf955839163711e2115aaa27095f15779623c4b5141a61"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/sp-linux-arm64.gz"
      sha256 "2df4ef384bcbe213aa6b01bdc5e6d42ae5ec4e72b9db5cb6776affaa5f565ad7"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/sp-linux-amd64.gz"
      sha256 "56d87fa0defc5a3f51ffab5f0a1da60b9eafd5f342bb9885d4838c2dc0fe6fa0"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
