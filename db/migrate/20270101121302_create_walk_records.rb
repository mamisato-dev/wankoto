class CreateWalkRecords < ActiveRecord::Migration[7.2]
  def change
    create_table :walk_records do |t|
      t.references :user, null: false, foreign_key: true  # 記録した人
      t.references :dog, null: false, foreign_key: true   # 記録のわんこ
      t.datetime :started_at, null: false                 # 出発した時間
      t.datetime :ended_at                                # 帰宅した時間
      t.text :memo                                        # メモ

      t.timestamps
    end
  end
end
