require "rails_helper"

RSpec.describe Agent, type: :model do
  describe "validations" do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:threshold) }
    it { should validate_numericality_of(:threshold)
                  .is_greater_than(0)
                  .is_less_than_or_equal_to(1) }
  end

  describe "associations" do
    it { should have_many(:policies).dependent(:destroy) }
    it { should have_many(:audit_logs).dependent(:destroy) }
  end

  describe "#generate_api_key" do
    it "gera api_key automaticamente ao criar" do
      agent = create(:agent)
      expect(agent.api_key).to be_present
      expect(agent.api_key.length).to eq(64)
    end

    it "não sobrescreve api_key existente" do
      agent = create(:agent, api_key: "chave-customizada")
      expect(agent.api_key).to eq("chave-customizada")
    end
  end
end