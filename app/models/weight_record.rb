class WeightRecord < ApplicationRecord
  belongs_to :user
  belongs_to :dog

  validates :recorded_at, presence: true
  # 体重は必須、0より大きく100未満
  validates :weight, presence: true, numericality: { greater_than: 0, less_than: 100 }
end
