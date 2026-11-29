class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  version "0.58.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/archive/refs/tags/v0.57.1.tar.gz"
      sha256 "5ad12279d5f3f6e9f6aa3a6aaa2a96279736e4131ce8e5ec13643ad3cfc89b67"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.58.0/solidping-darwin-amd64.gz"
      sha256 "937e7fae35c851b8e3e017f782e079d1b6d22ac26b8be69e2f2eadb28e13537b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.58.0/solidping-linux-arm64.gz"
      sha256 "0527914e8c5834d07898b62b97c79f36078a4265bc599fc128d05ada53c1b273"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.58.0/solidping-linux-amd64.gz"
      sha256 "5de0e76d2924f22c96560755aba9de90ba8f609e24bc036b12fdb3fa7d0cf531"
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
