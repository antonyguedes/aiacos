require "rails_helper"

RSpec.describe PolicyEngine do
  let(:agent)  { create(:agent, threshold: 0.80) }

  describe "#evaluate" do
    context "sem políticas cadastradas" do
      it "permite a ação" do
        vector = Array.new(384) { rand(-1.0..1.0) }
        result = described_class.new(agent: agent, action_vector: vector).evaluate
        expect(result[:decision]).to eq("allow")
        expect(result[:score]).to eq(0.0)
      end
    end

    context "com políticas cadastradas" do
      it "bloqueia quando similaridade >= threshold" do
        vector = Array.new(384) { rand(-1.0..1.0) }
        create(:policy, agent: agent, embedding: vector)

        result = described_class.new(agent: agent, action_vector: vector).evaluate
        expect(result[:decision]).to eq("block")
        expect(result[:score]).to be >= 0.80
      end
    end
  end
end