FactoryBot.define do
  factory :walk_record do
    user { nil }
    dog { nil }
    started_at { "2027-01-01 12:13:02" }
    ended_at { "2027-01-01 12:13:02" }
    memo { "MyText" }
  end
end
