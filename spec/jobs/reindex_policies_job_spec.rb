require "rails_helper"

RSpec.describe ReindexPoliciesJob, type: :job do
  let(:agent) { create(:agent) }

  before do
    allow(EmbeddingPipeline).to receive(:generate).and_return(
      Array.new(384) { rand(-1.0..1.0) }
    )
  end

  describe "#perform" do
    it "reindexe todas as políticas ativas" do
      create(:policy, agent: agent, embedding: Array.new(384) { 0.1 })
      create(:policy, agent: agent, embedding: Array.new(384) { 0.2 })

      expect(EmbeddingPipeline).to receive(:generate).twice

      described_class.new.perform
    end

    it "reindexe apenas políticas de um agente específico" do
      outro_agent = create(:agent)
      create(:policy, agent: agent,       embedding: Array.new(384) { 0.1 })
      create(:policy, agent: outro_agent, embedding: Array.new(384) { 0.2 })

      expect(EmbeddingPipeline).to receive(:generate).once

      described_class.new.perform(agent.id)
    end
  end
end