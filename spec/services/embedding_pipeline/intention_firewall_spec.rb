require "rails_helper"

RSpec.describe IntentionFirewall do
  let(:agent) { create(:agent, threshold: 0.80) }

  before do
    allow(EmbeddingPipeline).to receive(:generate).and_return(
      Array.new(384) { rand(-1.0..1.0) }
    )
  end

  describe "#call" do
    it "retorna decisão allow ou block" do
      result = described_class.new(agent: agent, action_text: "list files").call
      expect(result[:decision]).to be_in(%w[allow block])
    end

    it "persiste um audit_log" do
      expect {
        described_class.new(agent: agent, action_text: "list files").call
      }.to change(AuditLog, :count).by(1)
    end

    it "audit_log tem o agent correto" do
      described_class.new(agent: agent, action_text: "list files").call
      expect(AuditLog.last.agent).to eq(agent)
    end
  end
end