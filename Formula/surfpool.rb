class Surfpool < Formula
  desc "Solana Foundation's surfpool - a tool for Solana network participation"
  homepage "https://github.com/solana-foundation/surfpool"
  version "1.12.0"

  if Hardware::CPU.arm?
    url "https://github.com/solana-foundation/surfpool/releases/download/v1.12.0/surfpool-darwin-arm64.tar.gz"
    sha256 "6a82037f89f3c324559ca1fdc0c2687d62ea71560c0ccf63037c09531d468d0e"
  else
    url "https://github.com/solana-foundation/surfpool/releases/download/v1.12.0/surfpool-darwin-x64.tar.gz"
    sha256 "992fabc841301244a964a917110186aea4df6a938706775bd221912de6d4b007"
  end

  def install
    bin.install "surfpool"
  end

  test do
    system "#{bin}/surfpool", "--version"
  end
end
