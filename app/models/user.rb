class User < ApplicationRecord
  # Sorcery のログイン機能を使う
  authenticates_with_sorcery!

  # ニックネームは必須・20文字まで
  validates :nickname, presence: true, length: { maximum: 20 }

  # メールアドレスは必須・他の人と同じものは使えない・メールアドレスの形になっていること
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }

  # パスワードは、新しく登録するときと、パスワードを変更するときだけ確かめる
  validates :password, length: { minimum: 8 }, if: -> { new_record? || changes[:crypted_password] }
  validates :password, confirmation: true, if: -> { new_record? || changes[:crypted_password] }
  validates :password_confirmation, presence: true, if: -> { new_record? || changes[:crypted_password] }
end
