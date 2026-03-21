require "rails_helper"

RSpec.describe EmbeddingPipeline::Factory do
  describe ".build" do
    context "quando EMBEDDING_BACKEND=local" do
      it "retorna instância de Local" do
        allow(ENV).to receive(:fetch).with("EMBEDDING_BACKEND", "local").and_return("local")
        expect(described_class.build).to be_a(EmbeddingPipeline::Local)
      end
    end

    context "quando EMBEDDING_BACKEND=ollama" do
      it "retorna instância de Ollama" do
        allow(ENV).to receive(:fetch).with("EMBEDDING_BACKEND", "local").and_return("ollama")
        expect(described_class.build).to be_a(EmbeddingPipeline::Ollama)
      end
    end

    context "quando backend desconhecido" do
      it "levanta ArgumentError" do
        allow(ENV).to receive(:fetch).with("EMBEDDING_BACKEND", "local").and_return("openai")
        expect { described_class.build }.to raise_error(ArgumentError, /Backend desconhecido/)
      end
    end
  end
end