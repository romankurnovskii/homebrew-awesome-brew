class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/solidping-darwin-arm64.gz"
      sha256 "153b032bdedc991d019826404fd82ddfc27b48159f650f8f43c13bab4897eb48"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/solidping-darwin-amd64.gz"
      sha256 "f6b2578506dce58d5a3703eb6a170e63350b32d2e687f930e03efcf44a8e2217"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/solidping-linux-arm64.gz"
      sha256 "035ece22abb62afaaaee034228ecede9aac1238129d83f0dbec6592611d36409"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.1/solidping-linux-amd64.gz"
      sha256 "aa426c66b158c2c04a97f4e6f40b2a305d47062a107391339f0cce66a1db9927"
    end
  end

  def install
    bin.install Dir["solidping-*"].first => "solidping"
  end

  # config.yml and the SQLite database live in the working directory.
  service do
    run [opt_bin/"solidping", "serve"]
    working_dir var/"solidping"
    keep_alive crashed: true
    log_path var/"log/solidping.log"
    error_log_path var/"log/solidping.log"
  end

  test do
    assert_match "SolidPing monitoring service", shell_output("#{bin}/solidping --help")
  end
end
