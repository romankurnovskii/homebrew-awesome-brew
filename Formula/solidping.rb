class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  version "0.60.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/archive/refs/tags/v0.59.0.tar.gz"
      sha256 "456b39cbc232b563b6da867174ee00db329d928d9113a514fa4776c969d4e09d"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.60.0/solidping-darwin-amd64.gz"
      sha256 "fab80867810578bc287171cdd2b839eff60b4cbdfabd9e64629eb28eba9f487f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.60.0/solidping-linux-arm64.gz"
      sha256 "5e1ddd6897d91a98eeb16723d4880b6d2e6923ddd4d753d954401153382cd080"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.60.0/solidping-linux-amd64.gz"
      sha256 "786a3a5c73428a02227e5d8e0b37de1ade2ff3449829797e3c88c1c6e8d77d8d"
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
