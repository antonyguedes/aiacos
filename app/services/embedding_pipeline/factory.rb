module EmbeddingPipeline
  class Factory
    BACKENDS = {
      "local"  => EmbeddingPipeline::Local,
      "ollama" => EmbeddingPipeline::Ollama
    }.freeze

    def self.build
      backend = ENV.fetch("EMBEDDING_BACKEND", "local")
      klass   = BACKENDS.fetch(backend) do
        raise ArgumentError,
              "Backend desconhecido: '#{backend}'. Use: #{BACKENDS.keys.join(', ')}"
      end
      klass.new
    end
  end
end