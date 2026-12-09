class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/solidping-darwin-arm64.gz"
      sha256 "86fe9922244691402a27a106e2cb1fafe1f9c29559ef6ff0c1435dae5377acf9"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/solidping-darwin-amd64.gz"
      sha256 "da900ffb12a9ca4123a8460c6f8d68bcda738d0a800835bb3699ee7d1ed0f1f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/solidping-linux-arm64.gz"
      sha256 "b73bb375855d57193db16959b9ad32464bd234ae7fdc6862a62e6f51293fe81a"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.66.0/solidping-linux-amd64.gz"
      sha256 "2bb931b45f819878d4deed6c9866f3ea0a55aba80c79a1f510f88f210e35e574"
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
