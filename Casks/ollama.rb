cask "ollama" do
  version "v0.40.22"

  url "https://github.com/ollama/ollama/releases/download/v0.40.22/Ollama-darwin.zip"
  name "ollama"
  desc "ollama - get up and running with Llama 2, Mistral, and other large language models locally"
  homepage "https://github.com/ollama/ollama"
  sha256 "5e6a73767627f0acf6df31e3b53382507d334ef070b7ddce8a21ab1c8508f14f"

  auto_updates true

  app "ollama.app"

  zap trash: [
    "~/Library/Application Support/ollama",
  ]
end
