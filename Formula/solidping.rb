class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/solidping-darwin-arm64.gz"
      sha256 "7012436058b07341ae3ff13926892294dab7caf867da23cb028064a6d37432ea"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/solidping-darwin-amd64.gz"
      sha256 "f712757467ea22ef75c64020242fd4a11662c00d3f4f6548f541accf26ec96bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/solidping-linux-arm64.gz"
      sha256 "c4ebf95e66a30349ff460dcbdda896b1a7f76e739b1b87d737f791b3a29ec87d"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.0/solidping-linux-amd64.gz"
      sha256 "022a302212674c6ebbb8940211c68473fad84b5648af01f295ce0f8b906e17a2"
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
