class Food < ApplicationRecord
  belongs_to :dog
  has_many :food_records, dependent: :destroy

  # フード名は必須・50文字まで・同じわんこの中で重複しない
  validates :name, presence: true, length: { maximum: 50 }, uniqueness: { scope: :dog_id }
end
