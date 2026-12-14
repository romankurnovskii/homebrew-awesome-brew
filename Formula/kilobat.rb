class Kilobat < Formula
  desc "macOS network diagnostics CLI and MCP server"
  homepage "https://kilobat.app"
  url "https://kilobat.app/downloads/kilobat-cli-1.63.2-universal.tar.gz"
  version "0.55.2"
  sha256 "0a35ae6a3c8457254d0289f20b84e3e6f0b5d333b17e0db13a21548db0cc5f8c"
  license all_of: ["GPL-3.0-only", "CC-BY-4.0", "BSD-2-Clause"]

  livecheck do
    url "https://github.com/seifip/kilobat-cli"
    strategy :github_latest
  end

  depends_on macos: :sonoma

  def install
    libexec.install Dir["*"]
    man1.install libexec/"kilobat.1"
    bash_completion.install libexec/"kilobat.bash" => "kilobat"
    fish_completion.install libexec/"kilobat.fish"
    zsh_completion.install libexec/"kilobat.zsh" => "_kilobat"
    bin.write_exec_script libexec/"kilobat"
    bin.install_symlink "kilobat" => "kb"
  end

  test do
    assert_match "kilobat #{version}", shell_output("#{bin}/kilobat --version")
    assert_match "kilobat #{version}", shell_output("#{bin}/kb --version")
    assert_match "MCP server", shell_output("#{bin}/kilobat --output human mcp --help")
  end
end
