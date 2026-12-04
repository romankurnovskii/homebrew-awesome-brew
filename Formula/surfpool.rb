class Surfpool < Formula
  desc "Solana Foundation's surfpool - a tool for Solana network participation"
  homepage "https://github.com/solana-foundation/surfpool"
  version "1.9.0"

  if Hardware::CPU.arm?
    url "https://github.com/solana-foundation/surfpool/releases/download/v1.9.0/surfpool-darwin-arm64.tar.gz"
    sha256 "b5ed3af70577d3647ee16f4d560eedd3bd2b96fa5a10918d685fab1423d81e18"
  else
    url "https://github.com/solana-foundation/surfpool/releases/download/v1.9.0/surfpool-darwin-x64.tar.gz"
    sha256 "5b091a073d5b209f79db531540c51e649da21b4a15ffbe321dcdf76a1380bdda"
  end

  def install
    bin.install "surfpool"
  end

  test do
    system "#{bin}/surfpool", "--version"
  end
end
