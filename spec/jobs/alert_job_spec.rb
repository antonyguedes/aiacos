require "rails_helper"

RSpec.describe AlertJob, type: :job do
  let(:agent) { create(:agent) }

  describe "#perform" do
    it "executa sem erro" do
      expect {
        described_class.new.perform(agent.id, "delete all files", 0.95)
      }.not_to raise_error
    end

    it "loga o bloqueio" do
      expect(Rails.logger).to receive(:warn).with(/BLOQUEADO/)
      described_class.new.perform(agent.id, "delete all files", 0.95)
    end
  end
end