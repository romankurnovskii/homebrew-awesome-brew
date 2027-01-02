class Zeroci < Formula
  desc "Offline GitHub Actions, AI-Reviewer CI, Dockerfile & Compose security auditor"
  homepage "https://liebreichsoftware.com/apps/zeroci/"
  url "https://github.com/Liebreich-Software/zeroci/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "887bb424871c07f6dc36cb417e6fa7c478fb8e9268829779292343feed37be43"
  license "Apache-2.0"

  depends_on "node"

  def install
    (libexec/"cli").install "cli/zeroci-audit.js"
    (libexec/"vscode/src/core").install Dir["vscode/src/core/*.js"]
    chmod 0755, libexec/"cli/zeroci-audit.js"
    (bin/"zeroci-audit").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli/zeroci-audit.js" "$@"
    EOS
    chmod 0755, bin/"zeroci-audit"
    bin.install_symlink bin/"zeroci-audit" => "zeroci"
  end

  test do
    assert_match "Usage: zeroci-audit", shell_output("#{bin}/zeroci-audit --help")
    assert_match "1.2.1", shell_output("#{bin}/zeroci-audit --version")
    assert_match "Usage: zeroci-audit", shell_output("#{bin}/zeroci --help")

    empty_dir = testpath/"empty"
    empty_dir.mkpath
    empty_out = shell_output("#{bin}/zeroci-audit --repo #{empty_dir} --format json 2>&1", 2)
    assert_match "no_supported_files", empty_out

    bad_dir = testpath/"bad"
    (bad_dir/".github/workflows").mkpath
    (bad_dir/"Dockerfile").write("FROM ubuntu:latest\nRUN curl -sSL https://example.com/install.sh | sh\n")
    (bad_dir/".github/workflows/ai.yml").write(<<~YAML)
      name: AI Review
      on: issue_comment
      permissions:
        contents: write
      jobs:
        r:
          runs-on: ubuntu-latest
          steps:
            - uses: anthropics/claude-code-action@main
            - run: claude -p review --dangerously-skip-permissions
    YAML
    bad_out = shell_output("#{bin}/zeroci-audit --repo #{bad_dir} --format json --fail-on error 2>&1", 1)
    assert_match "ZC-DKR-", bad_out
    assert_match "ZC-GHA-013", bad_out
    assert_match "ZC-GHA-014", bad_out
  end
end
