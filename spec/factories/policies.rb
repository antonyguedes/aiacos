FactoryBot.define do
  factory :policy do
    association :agent
    description { Faker::Lorem.sentence }
    active      { true }
  end
end