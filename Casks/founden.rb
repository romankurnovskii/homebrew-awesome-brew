cask "founden" do
  version :latest
  sha256 :no_check

  url "https://api.founden.ai/companion/artifacts/Founden.dmg",
      verified: "api.founden.ai/companion/artifacts/"
  name "Founden"
  desc "Build and run autonomous software companies using your own AI plan"
  homepage "https://founden.ai/desktop"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :catalina"

  app "Founden.app"

  zap trash: [
    "~/Library/Application Support/ai.omega.founden",
    "~/Library/Caches/ai.omega.founden",
    "~/Library/Preferences/ai.omega.founden.plist",
    "~/Library/WebKit/ai.omega.founden",
  ]

  caveats <<~EOS
    Founden runs Claude Code or OpenAI Codex locally on your own AI plan,
    keeping your company's full git repository on your disk with sign-in, PostgreSQL,
    Stripe billing, email, and hosting wired in.

    Get started:
      - Desktop overview: https://founden.ai/desktop
      - Self-serve plans ($9 first mo Pro / $29/mo, Max $99/mo, Team $249/mo, or $19 once): https://founden.ai/plans
      - Estimate monthly/annual running cost (no sign-in): https://founden.ai/blueprint
      - Compare Founden against 41 AI builders: https://founden.ai/compare
      - Remote MCP server (no key required): https://founden.ai/v1/founden/mcp
  EOS
end
