cask "ollama" do
  version "v0.40.25"

  url "https://github.com/ollama/ollama/releases/download/v0.40.25/Ollama-darwin.zip"
  name "ollama"
  desc "ollama - get up and running with Llama 2, Mistral, and other large language models locally"
  homepage "https://github.com/ollama/ollama"
  sha256 "f5aef5fd69ab8da5d075bff558caaae58f663cc10894e7ca1f5ce854aa765c2d"

  auto_updates true

  app "ollama.app"

  zap trash: [
    "~/Library/Application Support/ollama",
  ]
end
