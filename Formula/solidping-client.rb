class SolidpingClient < Formula
  desc "SolidPing CLI (sp): manage and monitor SolidPing instances"
  homepage "https://solidping.io"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/sp-darwin-arm64.gz"
      sha256 "6ecc0634b8c6f475b608cb3f225e444bdd2921ec5fb5d74fd7a5402da67a600c"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/sp-darwin-amd64.gz"
      sha256 "c402ac7199ef581f4dd4839f4e7521179e33f40664838f688a72017340c2d739"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/sp-linux-arm64.gz"
      sha256 "1c236fd07b57851670b5f8cf7c509dc3e663eacfa19794c899df150e700af63b"
    end
    on_intel do
      url "https://github.com/solidping/solidping/releases/download/v0.78.1/sp-linux-amd64.gz"
      sha256 "68c9828e968574424b9fce37c6bb0c0c2fb34d9c717646478f2058c36c5d108e"
    end
  end

  def install
    bin.install Dir["sp-*"].first => "sp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sp --version")
  end
end
