class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/solidping-darwin-arm64.gz"
      sha256 "07885ffc76d320c8bdbb3195f6a5970ee9a4e1749854ac2d4bf6049b54fe2e07"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/solidping-darwin-amd64.gz"
      sha256 "af624561437623309287a01fdb70b6045408f176af96f518b35ca0da33edf171"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/solidping-linux-arm64.gz"
      sha256 "7218215257203fe29bcfce8addbddcba83958f44304d8e6d227444f4ccaf6033"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.77.0/solidping-linux-amd64.gz"
      sha256 "cd92dbb778e44fe8b00c498debaee319abdbe4b4e14b34b56bf08792571ec61c"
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
