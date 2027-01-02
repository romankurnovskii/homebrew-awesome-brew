class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/solidping-darwin-arm64.gz"
      sha256 "4379e43856d7155b9394365ba0270cf93706988717be934b5c24525a5db31561"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/solidping-darwin-amd64.gz"
      sha256 "810bfcce4d16f95d6c690567f577dc28fb804d313bc6b6b262511c0f23d47336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/solidping-linux-arm64.gz"
      sha256 "8ab27a50a2699c56f5d01d359a6074ab817aedd573a92fcd1e7524e08a41d55c"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.81.0/solidping-linux-amd64.gz"
      sha256 "130e80592d93207078af1665fc5c1b6fe2adc01994dded743f52542c7085284b"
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
