require "rails_helper"

RSpec.describe Policy, type: :model do
  describe "validations" do
    it { should validate_presence_of(:description) }
  end

  describe "associations" do
    it { should belong_to(:agent) }
  end
end