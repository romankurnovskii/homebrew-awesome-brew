cask "ollama" do
  version "v0.40.24"

  url "https://github.com/ollama/ollama/releases/download/v0.40.24/Ollama-darwin.zip"
  name "ollama"
  desc "ollama - get up and running with Llama 2, Mistral, and other large language models locally"
  homepage "https://github.com/ollama/ollama"
  sha256 "7f807c95fc0cbe77c72addc94354777c87bb7db5490073bd7bb8eef344239e69"

  auto_updates true

  app "ollama.app"

  zap trash: [
    "~/Library/Application Support/ollama",
  ]
end
