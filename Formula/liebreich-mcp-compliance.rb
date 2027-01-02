class LiebreichMcpCompliance < Formula
  desc "Zero-dependency CLI, Ed25519 verifier & stdio MCP bridge for EU compliance"
  homepage "https://liebreichsoftware.com/agents/"
  url "https://registry.npmjs.org/liebreich-mcp-compliance/-/liebreich-mcp-compliance-1.6.2.tgz"
  sha256 "0371d6b8ef3d7a8a1795fb4d30ea2153c9a9f7d0b79f60036ce26e9770165cde"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "Liebreich Software CLI", shell_output("#{bin}/liebreich-mcp-compliance --help")
    assert_match "Liebreich Software CLI", shell_output("#{bin}/liebreich --help")
    (testpath/"invalid.xml").write("<Invoice><ID>BAD</ID></Invoice>")
    output = shell_output("#{bin}/xrechnung-en16931-check #{testpath}/invalid.xml 2>&1", 1)
    assert_match "BR-03", output
  end
end
