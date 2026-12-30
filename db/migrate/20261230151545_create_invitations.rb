class CreateInvitations < ActiveRecord::Migration[7.2]
  def change
    create_table :invitations do |t|
      t.string :invite_code, null: false, index: { unique: true }   # 招待コード（重複しない）
      t.references :user, null: false, foreign_key: true            # 招待した人
      t.references :dog, null: false, foreign_key: true             # 招待先のわんこ
      t.datetime :used_at                                           # コードが使用された日時（空なら未使用）
      t.datetime :expires_at, null: false                           # 有効期限

      t.timestamps
    end
  end
end
