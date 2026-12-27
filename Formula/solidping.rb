class Solidping < Formula
  desc "Self-hostable uptime monitoring: 40 check types, multi-region, status pages"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/solidping-darwin-arm64.gz"
      sha256 "e88a9d125bba2c674f9e4c6a7902e5211d3ba56532a6456c1e143219dbde957e"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/solidping-darwin-amd64.gz"
      sha256 "a28563195df91f7abc40b23b45a3c1fd8e07d9face6d70446af871357f8f9dd8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/solidping-linux-arm64.gz"
      sha256 "3d60fd0e1ff8406629eb507decde6e5c80e028af601a492f79c57651250e0d76"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/solidping-linux-amd64.gz"
      sha256 "633dd882944c70a35b6c09b8c157efd786615d9533abbccdb5711aa0fdebe3cd"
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
