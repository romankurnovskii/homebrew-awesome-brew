class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/solidping-darwin-arm64.gz"
      sha256 "977d2d1e23f58610f080a028116600bbd7a9afa1f6014b26b3cac8aa33a424a8"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/solidping-darwin-amd64.gz"
      sha256 "49a0995a95f35729b4160a5b61640d7077ad0b77d3ba3039f758262364078214"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/solidping-linux-arm64.gz"
      sha256 "2810772ecca3eba0b76bce7a5c2899320cf4ddd10cc5eec1b973c9a935aee4f8"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.62.1/solidping-linux-amd64.gz"
      sha256 "ec9682504c72fecbb4f9a4ca95aa06952cac3c98cd127c1d91b386199824ba7b"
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
