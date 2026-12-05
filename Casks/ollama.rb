cask "ollama" do
  version "v0.40.21"

  url "https://github.com/ollama/ollama/releases/download/v0.40.21/Ollama-darwin.zip"
  name "ollama"
  desc "ollama - get up and running with Llama 2, Mistral, and other large language models locally"
  homepage "https://github.com/ollama/ollama"
  sha256 "b5e12ce96e2d391271a1561d03a486b91691e96fd32d232c20d638fcdb509077"

  auto_updates true

  app "ollama.app"

  zap trash: [
    "~/Library/Application Support/ollama",
  ]
end
