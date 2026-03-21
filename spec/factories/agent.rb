FactoryBot.define do
  factory :agent do
    name      { Faker::Company.name }
    threshold { 0.80 }
    active    { true }
  end
end