class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/solidping-darwin-arm64.gz"
      sha256 "f9b8f41a58711ff43036e037f9e60fa007847eb1a57b2507ff69602d75042401"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/solidping-darwin-amd64.gz"
      sha256 "6b31837020637a3fd0014787bd43428c1f17505c683c4c3834c0dc526d83511f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/solidping-linux-arm64.gz"
      sha256 "49db9cbe5949bf32af62d3b11de203a7f3ad7b48c076f83bf14047f80cebe03f"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.73.0/solidping-linux-amd64.gz"
      sha256 "4a4a6a6ed54bf594fa7cd4aa85cf24d7f1e2ce62abc6e6aa92174176b5b26e8e"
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
