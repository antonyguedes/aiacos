module EmbeddingPipeline
  def self.generate(text)
    Factory.build.generate(text)
  end
end