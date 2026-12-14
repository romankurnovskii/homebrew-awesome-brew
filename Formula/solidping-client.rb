class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/sp-darwin-arm64.gz"
      sha256 "95f1f175f4f2210f93e2403aa681579d33f994dbd76481d7961328a258a89312"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/sp-darwin-amd64.gz"
      sha256 "6062bbcba5e30653c8dd5db9474cf2b8ee4c8e0fe21321bd93c20d4d6fdef3cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/sp-linux-arm64.gz"
      sha256 "8c69706225ac13341a83cca4511a8aedc10d75c92641107d850e3278fe40b005"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/sp-linux-amd64.gz"
      sha256 "b528c6fb48fdac5c2da14fd8d78309f3bb8366771ef5a6d68855393241f741db"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
