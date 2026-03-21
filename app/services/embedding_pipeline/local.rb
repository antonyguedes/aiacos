require "informers"

module EmbeddingPipeline
  class Local < Base
    MODEL_NAME = "sentence-transformers/all-MiniLM-L6-v2"

    def model
      @model ||= Informers.pipeline("embedding", MODEL_NAME)
    end

    def generate(text)
      model.(text)
    end
  end
end