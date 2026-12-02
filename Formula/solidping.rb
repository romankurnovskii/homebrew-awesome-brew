class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  version "0.61.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/archive/refs/tags/v0.61.0.tar.gz"
      sha256 "ae7e8a2ea7ad3420b4febf998ba610e899a8d720c780f24aa901e47b36a29a0a"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.61.0/solidping-darwin-amd64.gz"
      sha256 "d8e0b20d49669f48a0b702f0f1b4e27e0fcc9611d397403e43d943965d59e734"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.61.0/solidping-linux-arm64.gz"
      sha256 "0da722f46e6ccf5530676309203bf3dad3dc1541d364ae542a51a98337bd2e97"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.61.0/solidping-linux-amd64.gz"
      sha256 "bab7dc9a04906a541faefc9499810b3160e2551ec525ccc562c5a86fd2ac9e1c"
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
