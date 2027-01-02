class FoodRecord < ApplicationRecord
  belongs_to :user
  belongs_to :dog
  # フードは、フード名（food_name）から自動で探すので、ここでは必須を確かめない
  # フード名が空なら「フード名を入力してください」が出る。データベースでも food_id は必須にしてある。
  belongs_to :food, optional: true

  # 画面から受け取るフード名（テーブルには保存しない、一時的な入れ物）
  attr_writer :food_name

  # ルールを確かめる前に、残した量が空なら0にする
  before_validation :set_default_leftover_amount
  # ルールを確かめる前に、フード名から Food を探す（なければ作る）
  before_validation :assign_food

  validates :recorded_at, presence: true
  validates :food_name, presence: true
  # ごはんの量は必須・0より大きく1000以下（空のときは「入力してください」だけを出す）
  validates :amount, presence: true, numericality: { greater_than: 0, less_than_or_equal_to: 1000, allow_nil: true }
  # 残した量は、0以上で、ごはんの量より多くならない
  validates :leftover_amount, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: :amount }, if: -> { amount.present? }
  validates :memo, length: { maximum: 200 }

  # 入力欄に出すフード名（新しく入力した名前があればそれ、なければこの記録のフードの名前）
  def food_name
    @food_name || food&.name
  end

  # ごはんを残したか（いつもと違う記録の色付けに使う）
  def leftover?
    leftover_amount.to_f.positive?
  end

  # 気になる記録か（カレンダーやホームの色つけに使う）
  def unusual?
    leftover?
  end

  private

  # 残した量が空なら、0にする
  def set_default_leftover_amount
    self.leftover_amount = 0 if leftover_amount.blank?
  end

  # そのわんこのフードの中から、同じ名前のものを探す。なければ新しく作る
  def assign_food
    return if food_name.blank? || dog.nil?

    self.food = dog.foods.find_or_create_by!(name: food_name.strip)
  end
end
