class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/solidping-darwin-arm64.gz"
      sha256 "ba7f00b945109fc597a20c5b7e0bbe04f5e2af5aeef02db7a8649b9f0a1ff798"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/solidping-darwin-amd64.gz"
      sha256 "b25d63c81a36adc4d15b40e58bfb113acb919d4dee47e2dee97cf6f109b060da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/solidping-linux-arm64.gz"
      sha256 "e34d3f876aa5e3c574a14360c6ad9e40dce0d5fd3ac75630b3dda4eca6252b97"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.80.0/solidping-linux-amd64.gz"
      sha256 "aae9db3dd299b326dae6e1a898c05b7a283352f68f4f987f406b92293c5a88e0"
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
