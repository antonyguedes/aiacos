module EmbeddingPipeline
  class Ollama < Base
    def generate(text)
      response = client.embeddings(
        parameters: {
          model: ENV.fetch("OLLAMA_EMBED_MODEL", "nomic-embed-text"),
          input: text
        }
      )
      response.dig("data", 0, "embedding")
    end

    private

    def client
      @client ||= OpenAI::Client.new(
        access_token: "ollama",
        uri_base:     ENV.fetch("OLLAMA_URL", "http://localhost:11434")
      )
    end
  end
end