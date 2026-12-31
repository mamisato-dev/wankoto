class Invitation < ApplicationRecord
  belongs_to :user
  belongs_to :dog

  # 新しく作る時に、招待コードと期限を自動で入れる
  before_validation :set_invite_code, on: :create
  before_validation :set_expires_at, on: :create

  validates :invite_code, presence: true, uniqueness: true
  validates :expires_at, presence: true

  # 期限切れではないか
  def expired?
    expires_at < Time.current
  end

  # 使用済みの招待コードではないか
  def used?
    used_at.present?
  end

  # 使用できる招待コードか（期限内で、未使用）
  def usable?
    !expired? && !used?
  end

  # 招待コードを使って、user を対象のわんこの家族にする
  def accept!(user)
    # 家族に追加する　と　コードを使用済みにする　を、まとめて1つの作業として保存する
    transaction do
      dog.dog_members.create!(user: user)
      update!(used_at: Time.current)
    end
  end

  private

  # 8文字のランダムな英数字（大文字）を作る
  def set_invite_code
    self.invite_code ||= SecureRandom.alphanumeric(8).upcase
  end

  # 有効期限は、招待コード作成から24時間後にする
  def set_expires_at
    self.expires_at ||= 24.hours.from_now
  end
end
