class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/solidping-darwin-arm64.gz"
      sha256 "1bf0a193e84a7eb37a6b356dfb18569a84b5104a6c952361d0ca69ff942c61d8"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/solidping-darwin-amd64.gz"
      sha256 "c74c7c587f7abb7c769c916a4a709c7ce1ecd72843abcc2eb72861852e317697"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/solidping-linux-arm64.gz"
      sha256 "1325be5243560e020948d91c43c9464dca4aa864ad901b3f7494b17bfc99d99b"
    end
    on_intel do
      url "https://github.com/fclairamb/solidping/releases/download/v0.64.0/solidping-linux-amd64.gz"
      sha256 "31a83d88be9c64c332392a48e11a4aa2f97c9180fd92ff82e3c99234e1314ce9"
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
