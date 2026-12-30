class DogMember < ApplicationRecord
  belongs_to :user
  belongs_to :dog

  # 同じ人が、同じわんこの家族に2回入らないようにする
  validates :user_id, uniqueness: { scope: :dog_id }
end
