cask "ollama" do
  version "v0.40.23"

  url "https://github.com/ollama/ollama/releases/download/v0.40.23/Ollama-darwin.zip"
  name "ollama"
  desc "ollama - get up and running with Llama 2, Mistral, and other large language models locally"
  homepage "https://github.com/ollama/ollama"
  sha256 "71f42a24f409284e9ed0e5c6820e61177e63249884bb15a53abacb701a5b4338"

  auto_updates true

  app "ollama.app"

  zap trash: [
    "~/Library/Application Support/ollama",
  ]
end
