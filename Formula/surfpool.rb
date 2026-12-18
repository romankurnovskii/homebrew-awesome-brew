class Surfpool < Formula
  desc "Solana Foundation's surfpool - a tool for Solana network participation"
  homepage "https://github.com/solana-foundation/surfpool"
  version "1.11.0"
  url "https://github.com/solana-foundation/surfpool/releases/download/v1.11.0/surfpool-darwin-arm64.tar.gz"
  sha256 "fa626f23c488bbcfbd4efd6f20d68180b508d91b9137fc12baf69109d8aafdec"

  def install
    bin.install "surfpool"
  end

  test do
    system "#{bin}/surfpool", "--version"
  end
end
