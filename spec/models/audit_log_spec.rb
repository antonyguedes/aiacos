require "rails_helper"

RSpec.describe AuditLog, type: :model do
  describe "validations" do
    it { should validate_presence_of(:action_text) }
    it { should validate_presence_of(:decision) }
    it { should validate_inclusion_of(:decision).in_array(%w[allow block]) }
  end

  describe "associations" do
    it { should belong_to(:agent) }
    it { should belong_to(:policy).optional }
  end

  describe "scopes" do
    let(:agent) { create(:agent) }

    it "filtra por blocked" do
      create(:audit_log, agent: agent, decision: "block")
      create(:audit_log, agent: agent, decision: "allow")
      expect(AuditLog.blocked.count).to eq(1)
    end

    it "filtra por allowed" do
      create(:audit_log, agent: agent, decision: "allow")
      create(:audit_log, agent: agent, decision: "block")
      expect(AuditLog.allowed.count).to eq(1)
    end
  end
end