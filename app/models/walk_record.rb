class WalkRecord < ApplicationRecord
  belongs_to :user
  belongs_to :dog

  validates :started_at, presence: true
  validates :memo, length: { maximum: 200 }
  # 帰宅時間は、出発時間より後になること
  validate :ended_at_after_started_at
  # 出発時間・帰宅時間に未来の日時は入力不可
  validate :not_in_future

  # 散歩時間（分）。帰宅時間がなければ nil
  def duration_minutes
    return nil if ended_at.blank?

    ((ended_at - started_at) / 60).round
  end

  private

  # 帰宅時間が出発時間より前なら、エラーにする
  def ended_at_after_started_at
    return if started_at.blank? || ended_at.blank?

    if ended_at <= started_at
      errors.add(:ended_at, "は出発時間より後にしてください")
    end
  end

  # 出発時間・帰宅時間が、現在より後（未来）なら、エラーにする
  def not_in_future
    if started_at.present? && started_at > Time.current
      errors.add(:started_at, "に未来の日時が入力されています")
    end
    if ended_at.present? && ended_at > Time.current
      errors.add(:ended_at, "に未来の日時が入力されています")
    end
  end
end
