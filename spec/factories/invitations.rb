FactoryBot.define do
  factory :invitation do
    invite_code { "MyString" }
    user { nil }
    dog { nil }
    used_at { "2026-12-30 15:15:45" }
    expires_at { "2026-12-30 15:15:45" }
  end
end
