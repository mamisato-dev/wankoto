class Dog < ApplicationRecord
  # 家族（dog_members）を通して、ユーザーとつながる
  # dependent: :destroy：わんこを消したら、家族の繋がりも一緒に消す
  has_many :dog_members, dependent: :destroy
  has_many :users, through: :dog_members

  # 性別：データベースには数字で保存して、プログラムでは名前で扱う
  enum :sex, { male: 0, female: 1 }

  # 名前は必須・25文字まで
  validates :name, presence: true, length: { maximum: 25 }

  # 犬種は50文字まで（空でもOK）
  validates :breed, length: { maximum: 50 }

  # わんこへの招待コード（わんこを消したら、招待コードも消す）
  has_many :invitations, dependent: :destroy

  # わんこの体重の記録（わんこを消したら、記録も消す）
  has_many :weight_records, dependent: :destroy

  # わんこのトイレの記録（わんこを消したら、記録も消す）
  has_many :toilet_records, dependent: :destroy

  # わんこの散歩の記録（わんこを消したら、記録も消す）
  has_many :walk_records, dependent: :destroy

  # わんこのフード（わんこを消したら、フードも消す）
  has_many :foods, dependent: :destroy

  # わんこのご飯の記録（わんこを消したら、記録も消す）
  has_many :food_records, dependent: :destroy
end
