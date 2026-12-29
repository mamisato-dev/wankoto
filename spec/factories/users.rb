FactoryBot.define do
  # テスト用の「正しいUser」設計図
  factory :user do
    nickname { "たろう" }
    # sequence : 作るたびに番号を変えて、メールアドレスが重複しないようにする
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password" }
    password_confirmation { "password" }
  end
end
