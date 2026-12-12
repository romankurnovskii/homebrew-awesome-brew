class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/solidping-darwin-arm64.gz"
      sha256 "2bd7f2a8672f355bd64f54a41281eee37c5ebdba4c005743c6106d1714d4e694"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/solidping-darwin-amd64.gz"
      sha256 "63d753d7ffe140866d95d9b4b9c7ecc8e24b5d840293005fd03212f60986af01"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/solidping-linux-arm64.gz"
      sha256 "d13e7c09e1617f132273d7c4a880c9a08b30bef528969db5370106ef5f98ac8d"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.68.0/solidping-linux-amd64.gz"
      sha256 "b3cf58d095b550e67f39ab3bc64510aea184df38440b8140938dd9e84139f10d"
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
