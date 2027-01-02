class ToiletRecord < ApplicationRecord
  belongs_to :user
  belongs_to :dog

  # 種類：おしっこ・うんち
  enum :kind, { pee: 0, poop: 1 }
  # うんちの状態（prefix: :stool で、stool_firm? のように名前の前に stool_ が付く）
  enum :stool_condition, { firm: 0, slightly_soft: 1, very_soft: 2, other: 3 }, prefix: :stool

  # おしっこの時は、うんちの状態を空にする
  before_validation :clear_stool_condition, unless: :poop?

  validates :recorded_at, presence: true
  validates :kind, presence: true
  # うんちの時だけ、状態を必須にする
  validates :stool_condition, presence: true, if: :poop?
  validates :memo, length: { maximum: 200 }

  # うんちの状態が「しっかり」以外なら、気になる記録（カレンダーやホームの色つけに使う）
  def unusual?
    poop? && !stool_firm?
  end

  private

  def clear_stool_condition
    self.stool_condition = nil
  end
end
