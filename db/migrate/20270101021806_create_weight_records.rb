class CreateWeightRecords < ActiveRecord::Migration[7.2]
  def change
    create_table :weight_records do |t|
      t.references :user, null: false, foreign_key: true      # 記録した人
      t.references :dog, null: false, foreign_key: true       # 記録のわんこ
      t.datetime :recorded_at, null: false                     # 記録した日時
      t.decimal :weight, precision: 4, scale: 1, null: false  # 体重（例：6.8）

      t.timestamps
    end
  end
end
