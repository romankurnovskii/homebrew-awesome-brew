class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/solidping-darwin-arm64.gz"
      sha256 "6affdfe8342459d7a5ba97c7fc54ff5fe2bbed08bd9b97f22d308fbc4cec7176"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/solidping-darwin-amd64.gz"
      sha256 "d9087b4b44bb77412a2d06b5a51916a08cf25ff8258b9449ce047c5c9e4c7f13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/solidping-linux-arm64.gz"
      sha256 "582d5e458cde85f0a1503fd117a40f830d11609432fc09066621f7f4cc19d19b"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.67.0/solidping-linux-amd64.gz"
      sha256 "8c6b33853820b0c27992771d15746808ba2f19498deaf3846fa657b4f95a8b96"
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
