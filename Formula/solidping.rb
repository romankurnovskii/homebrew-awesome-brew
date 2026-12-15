class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/solidping-darwin-arm64.gz"
      sha256 "b914b7e918b328be89d69ba8216c1bdc38481b674e3e1c9f64328bd855796917"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/solidping-darwin-amd64.gz"
      sha256 "b420f59dde7dadb3adc0827f84ad422f52f4a274db049120187e590d3012843b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/solidping-linux-arm64.gz"
      sha256 "64e479614f92f9a18356c4e2f5fc30a740e79a11ab09f057a1626eb0239af2af"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.69.2/solidping-linux-amd64.gz"
      sha256 "1ae82e96773624ce62af08b220c91f477adf2e00e83a206836cb5df38c68e61b"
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
