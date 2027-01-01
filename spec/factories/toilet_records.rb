FactoryBot.define do
  factory :toilet_record do
    user { nil }
    dog { nil }
    recorded_at { "2027-01-01 09:49:12" }
    kind { 1 }
    stool_condition { 1 }
    memo { "MyText" }
  end
end
