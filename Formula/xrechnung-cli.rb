class XrechnungCli < Formula
  desc "Zero-egress CLI validator for XRechnung 3.0.2, ZUGFeRD 2.3 & EN 16931"
  homepage "https://liebreichsoftware.com/tools/de/xrechnung-zugferd-pruefen/?src=homebrew"
  url "https://github.com/Liebreich-Software/xrechnung-cli/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "e4e2a104bed00fd7103a9abbba19bd04c49cb46a0204975fda63eccf1888b3c7"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "xrechnung-cli v1.0.3", shell_output("#{bin}/xrechnung-cli --help")
    (testpath/"invalid.xml").write("<Invoice><ID>BAD</ID></Invoice>")
    output = shell_output("#{bin}/xrechnung-cli #{testpath}/invalid.xml 2>&1", 1)
    assert_match "BR-03", output
  end
end
