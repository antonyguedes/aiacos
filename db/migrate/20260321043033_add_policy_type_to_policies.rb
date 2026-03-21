class AddPolicyTypeToPolicies < ActiveRecord::Migration[8.1]
  def change
    add_column :policies, :policy_type, :string, default: "semantic", null: false
    add_column :policies, :rule_config, :jsonb, default: {}
  end
end