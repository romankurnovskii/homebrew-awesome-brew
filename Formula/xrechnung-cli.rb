class XrechnungCli < Formula
  desc "Zero-egress CLI validator for XRechnung 3.0.2, ZUGFeRD 2.3 & EN 16931 e-invoices"
  homepage "https://liebreichsoftware.com/tools/de/xrechnung-zugferd-pruefen/?src=homebrew"
  url "https://github.com/Liebreich-Software/xrechnung-cli/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "18a8253694e18e06de6bf9eacde406d473b2fbca337ecf194dfe887906d80b74"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match "XRechnung", shell_output("#{bin}/xrechnung-cli --help")
  end
end
