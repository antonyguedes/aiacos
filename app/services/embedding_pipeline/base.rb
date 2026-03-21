module EmbeddingPipeline
  class Base
    def generate(text)
      raise NotImplementedError, "#{self.class}#generate não implementado"
    end
  end
end