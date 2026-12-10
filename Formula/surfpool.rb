class Surfpool < Formula
  desc "Solana Foundation's surfpool - a tool for Solana network participation"
  homepage "https://github.com/solana-foundation/surfpool"
  version "1.10.0"

  if Hardware::CPU.arm?
    url "https://github.com/solana-foundation/surfpool/releases/download/v1.10.0/surfpool-darwin-arm64.tar.gz"
    sha256 "609a1f0024ec3c65991e6d5432425237087317d61e13ec4c7994a8134965f38f"
  else
    url "https://github.com/solana-foundation/surfpool/releases/download/v1.10.0/surfpool-darwin-x64.tar.gz"
    sha256 "d7410bd697224e88adb4854a7fcf60c635b59e54e34b3a728e828c246dab5857"
  end

  def install
    bin.install "surfpool"
  end

  test do
    system "#{bin}/surfpool", "--version"
  end
end
