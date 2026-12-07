class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/solidping-darwin-arm64.gz"
      sha256 "e479b8e3774c1283d0802411fa2a8faa3c34668e6ed439a2b1f61323fb4a7a85"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/solidping-darwin-amd64.gz"
      sha256 "109a32b6053cc8760d3a5083a2b85b48d1935d12a49a6ae3993fe505f61a3cd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/solidping-linux-arm64.gz"
      sha256 "6d71a2652f7f73f440b8b5c40f6cc5e2fa906d7546f8ee0b0ccf776c1838f4c6"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.65.0/solidping-linux-amd64.gz"
      sha256 "cbfcdee25b03f2e4615aedc44ce06c3b8200e59461aa9e41c1a4304a14773e5a"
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
