FactoryBot.define do
  factory :audit_log do
    association :agent
    action_text  { Faker::Lorem.sentence }
    score        { rand(0.0..1.0).round(4) }
    decision     { "allow" }
    backend_used { "local" }
  end
end