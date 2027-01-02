FactoryBot.define do
  factory :food_record do
    user { nil }
    dog { nil }
    food { nil }
    recorded_at { "2027-01-02 05:25:27" }
    amount { 1 }
    leftover_amount { 1 }
    memo { "MyText" }
  end
end
