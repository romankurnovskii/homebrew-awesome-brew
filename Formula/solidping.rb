class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.72.0/solidping-darwin-arm64.gz"
      sha256 "308b35ea665b7e20576a15c2730fd9ed7d0bc1a0931d2201a51bebbc3a52fa93"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.72.0/solidping-darwin-amd64.gz"
      sha256 "27ed528d440c5f6dacee6d27cb646bc76b44e17e6238468b97373b1bcebb6569"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.72.0/solidping-linux-arm64.gz"
      sha256 "0579f68fc16d67a8578e9bddb8644afc659631537bc8607bd133552a94d61500"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.72.0/solidping-linux-amd64.gz"
      sha256 "cefcbd97c950dcc796a4670045bd7c712206450651b73ed2a485787fdfff3607"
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
