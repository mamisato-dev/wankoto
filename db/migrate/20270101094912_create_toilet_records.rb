class CreateToiletRecords < ActiveRecord::Migration[7.2]
  def change
    create_table :toilet_records do |t|
      t.references :user, null: false, foreign_key: true  # 記録した人
      t.references :dog, null: false, foreign_key: true   # 記録のわんこ
      t.datetime :recorded_at, null: false                # 記録した日時
      t.integer :kind, null: false                        # トイレ（0：おしっこ、1：うんち）
      t.integer :stool_condition                          # うんちの状態（うんちの時だけ入力）
      t.text :memo                                        # メモ

      t.timestamps
    end
  end
end
