class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/solidping-darwin-arm64.gz"
      sha256 "bd5587afde9b268df135b4e9ad26b8a465f8e7151753bc8cd3872e115fa3197d"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/solidping-darwin-amd64.gz"
      sha256 "f1d2a7123cb744f6511aa3024d7e62abda2c9522a83a87a0e7b988be89778b02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/solidping-linux-arm64.gz"
      sha256 "1a995a06055cb42401a2c742ceee5e48d7d0facfcaa3adf9fea353ee6e33178c"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.70.0/solidping-linux-amd64.gz"
      sha256 "605d6678f5f6a4a8a479731f40acac06ed630e385aa3bc29d452625d759cc460"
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
