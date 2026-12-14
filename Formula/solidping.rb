class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/solidping-darwin-arm64.gz"
      sha256 "a4991c3c147a00d1cfdfcbf1d3b001796abfc4e4adf06b6e836ab96ffc685258"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/solidping-darwin-amd64.gz"
      sha256 "a5dacf1d3552aaa35f0b1fb8f83e41d5a1e076aa7f63305d1d473cccddc41bf1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/solidping-linux-arm64.gz"
      sha256 "70ca31ff3cdb9cfb579a5a1d21847cfd4c7350801eb45647c495c7f8f1c1ac7c"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.0/solidping-linux-amd64.gz"
      sha256 "f7dc3a01daf07e6ede356134ecac30912bcba6932489a10284c20889b9d90f5b"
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
